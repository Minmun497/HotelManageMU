package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Invoice;
import com.mycompany.hotelmumanage.model.RoomStay;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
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

    public Invoice layTheoDatPhong(int datPhongId) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM hoa_don WHERE dat_phong_id = ?")) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                Invoice h = new Invoice();
                h.setId(rs.getInt("id"));
                h.setDatPhongId(rs.getInt("dat_phong_id"));
                h.setGiamGia(rs.getLong("giam_gia"));
                h.setPhuongThuc(rs.getString("phuong_thuc"));
                h.setTrangThai(rs.getString("trang_thai"));
                long tt = rs.getLong("tong_tien");
                h.setTongTien(rs.wasNull() ? null : tt);
                h.setNgayTao(rs.getTimestamp("ngay_tao").toLocalDateTime());
                return h;
            }
        }
    }

    // Các đoạn ở của một đặt phòng (mỗi đoạn là một dòng tiền phòng)
    public List<RoomStay> layDoanO(int datPhongId) throws SQLException {
        String sql = "SELECT p.so_phong, l.tu_ngay, l.den_ngay, l.don_gia, "
                + "GREATEST(1, DATEDIFF(DATE(l.den_ngay), DATE(l.tu_ngay))) AS so_dem "
                + "FROM lich_su_phong l JOIN phong p ON l.phong_id = p.id "
                + "WHERE l.dat_phong_id = ? ORDER BY l.id";
        List<RoomStay> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    RoomStay s = new RoomStay();
                    s.setSoPhong(rs.getString("so_phong"));
                    s.setTuNgay(rs.getTimestamp("tu_ngay").toLocalDateTime());
                    Timestamp den = rs.getTimestamp("den_ngay");
                    s.setDenNgay(den == null ? null : den.toLocalDateTime());
                    s.setDonGia(rs.getLong("don_gia"));
                    s.setSoDem(rs.getInt("so_dem"));
                    ds.add(s);
                }
            }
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