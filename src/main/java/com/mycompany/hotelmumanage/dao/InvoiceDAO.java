package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Invoice;
import com.mycompany.hotelmumanage.model.RoomStay;
import com.mycompany.hotelmumanage.util.DBConnection;
import com.mycompany.hotelmumanage.util.GioHop;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;

public class InvoiceDAO {

    // Tạo hóa đơn nếu đặt phòng đã trả mà chưa có. IGNORE: đã có thì bỏ qua, không báo lỗi.
    public void taoNeuChuaCo(int datPhongId) throws SQLException {
        String sql = "INSERT IGNORE INTO hoa_don (dat_phong_id) "
                + "SELECT id FROM dat_phong WHERE id = ? AND trang_thai = 'DA_TRA_PHONG'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            ps.executeUpdate();
        }
    }

    // Đồng bộ tạo hóa đơn cho tất cả đơn đã trả phòng nhưng chưa lập hóa đơn
    public void dongBoTatCaChuaTao() throws SQLException {
        String sql = "INSERT IGNORE INTO hoa_don (dat_phong_id) "
                + "SELECT id FROM dat_phong WHERE trang_thai = 'DA_TRA_PHONG'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.executeUpdate();
        }
    }

    // Lấy danh sách hóa đơn kèm tìm kiếm từ khóa và lọc trạng thái
    public List<Invoice> layDanhSach(String tuKhoa, String trangThai) throws SQLException {
        dongBoTatCaChuaTao();

        StringBuilder sql = new StringBuilder(
            "SELECT h.*, d.tien_coc, k.ho_ten AS ten_khach, k.sdt AS sdt_khach, p.so_phong, "
            + "COALESCE((SELECT SUM(s.so_luong * s.don_gia) "
            + "          FROM dich_vu_su_dung s "
            + "          WHERE s.dat_phong_id = d.id), 0) AS tien_dich_vu, "
            + "COALESCE((SELECT SUM(db.so_luong * db.don_gia) "
            + "          FROM den_bu db "
            + "          WHERE db.dat_phong_id = d.id), 0) AS tien_den_bu "
            + "FROM hoa_don h "
            + "JOIN dat_phong d ON h.dat_phong_id = d.id "
            + "JOIN khach_hang k ON d.khach_hang_id = k.id "
            + "JOIN phong p ON d.phong_id = p.id "
            + "WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();
        if (trangThai != null && !trangThai.isBlank()) {
            sql.append("AND h.trang_thai = ? ");
            params.add(trangThai.trim());
        }
        if (tuKhoa != null && !tuKhoa.isBlank()) {
            String kw = "%" + tuKhoa.trim() + "%";
            sql.append("AND (CAST(h.id AS CHAR) LIKE ? OR CAST(d.id AS CHAR) LIKE ? "
                    + "OR k.ho_ten LIKE ? OR k.sdt LIKE ? OR p.so_phong LIKE ?) ");
            params.add(kw);
            params.add(kw);
            params.add(kw);
            params.add(kw);
            params.add(kw);
        }
        sql.append("ORDER BY (h.trang_thai = 'CHUA_THANH_TOAN') DESC, h.id DESC");

        List<Invoice> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Invoice h = mapInvoice(rs);
                    h.setTenKhach(rs.getString("ten_khach"));
                    h.setSdtKhach(rs.getString("sdt_khach"));
                    h.setSoPhong(rs.getString("so_phong"));
                    h.setTienCoc(rs.getLong("tien_coc"));
                    long tienDenBu = rs.getLong("tien_den_bu");
                    h.setTienDenBu(tienDenBu);
                    h.setTamTinh(rs.getLong("tien_dich_vu") + tienDenBu);
                    ds.add(h);
                }
            }
        }
        // Tính tiền phòng sau khi đóng kết nối danh sách để tránh giữ 2 kết nối cùng lúc
        for (Invoice h : ds) {
            h.setTamTinh(tinhTienPhong(h.getDatPhongId()) + h.getTamTinh());
        }
        return ds;
    }

    private long tinhTienPhong(int datPhongId) throws SQLException {
        long tong = 0;
        for (RoomStay s : layDoanO(datPhongId)) {
            tong += s.getThanhTien();
        }
        return tong;
    }

    public Invoice layTheoDatPhong(int datPhongId) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM hoa_don WHERE dat_phong_id = ?")) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                return mapInvoice(rs);
            }
        }
    }

    private Invoice mapInvoice(ResultSet rs) throws SQLException {
        Invoice h = new Invoice();
        h.setId(rs.getInt("id"));
        h.setDatPhongId(rs.getInt("dat_phong_id"));
        h.setGiamGia(rs.getLong("giam_gia"));
        h.setPhuongThuc(rs.getString("phuong_thuc"));
        h.setTrangThai(rs.getString("trang_thai"));
        long tt = rs.getLong("tong_tien");
        h.setTongTien(rs.wasNull() ? null : tt);
        Timestamp ngayTao = rs.getTimestamp("ngay_tao");
        if (ngayTao != null) {
            h.setNgayTao(ngayTao.toLocalDateTime());
        }
        return h;
    }

    // Các đoạn ở của một đặt phòng (mỗi đoạn là một dòng tiền phòng)
    public List<RoomStay> layDoanO(int datPhongId) throws SQLException {
        String sql = "SELECT p.so_phong, lp.hinh_thuc, l.tu_ngay, l.den_ngay, l.don_gia "
                + "FROM lich_su_phong l "
                + "JOIN phong p ON l.phong_id = p.id "
                + "JOIN loai_phong lp ON p.loai_phong_id = lp.id "
                + "WHERE l.dat_phong_id = ? ORDER BY l.tu_ngay, l.id";
        List<RoomStay> ds = new ArrayList<>();
        int tongDem = 0;
        RoomStay doanQuaDemCuoi = null;
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LocalDateTime tuNgay = rs.getTimestamp("tu_ngay").toLocalDateTime();
                    Timestamp den = rs.getTimestamp("den_ngay");
                    LocalDateTime denNgay = (den == null) ? null : den.toLocalDateTime();
                    LocalDateTime mocKetThuc = (denNgay == null) ? LocalDateTime.now() : denNgay;
                    boolean theoGio = "THEO_GIO".equals(rs.getString("hinh_thuc"));

                    RoomStay s = new RoomStay();
                    s.setSoPhong(rs.getString("so_phong"));
                    s.setTuNgay(tuNgay);
                    s.setDenNgay(denNgay);
                    s.setDonGia(rs.getLong("don_gia"));
                    s.setTheoGio(theoGio);
                    if (theoGio) {
                        s.setSoBlock(Math.max(2, GioHop.soBlock(tuNgay, mocKetThuc)));
                    } else {
                        int soDem = (int) Math.max(0, ChronoUnit.DAYS.between(tuNgay.toLocalDate(), mocKetThuc.toLocalDate()));
                        s.setSoDem(soDem);
                        tongDem += soDem;
                        doanQuaDemCuoi = s;
                    }
                    ds.add(s);
                }
            }
        }
        if (doanQuaDemCuoi != null && tongDem == 0) {
            doanQuaDemCuoi.setSoDem(1);
        }
        return ds;
    }

    // Chỉ sửa được khi hóa đơn chưa thanh toán. Trả về true nếu sửa được.
    public boolean capNhatGiamGia(int hoaDonId, long giamGia) throws SQLException {
        String sql = "UPDATE hoa_don SET giam_gia = ? WHERE id = ? AND trang_thai = 'CHUA_THANH_TOAN'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, giamGia);
            ps.setInt(2, hoaDonId);
            return ps.executeUpdate() > 0;
        }
    }

    // Chỉ thanh toán được một lần. Trả về true nếu vừa thanh toán thành công.
    public boolean thanhToan(int hoaDonId, String phuongThuc, long tongTien) throws SQLException {
        String sql = "UPDATE hoa_don SET phuong_thuc = ?, tong_tien = ?, trang_thai = 'DA_THANH_TOAN' "
                + "WHERE id = ? AND trang_thai = 'CHUA_THANH_TOAN'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, phuongThuc);
            ps.setLong(2, tongTien);
            ps.setInt(3, hoaDonId);
            return ps.executeUpdate() > 0;
        }
    }
}
