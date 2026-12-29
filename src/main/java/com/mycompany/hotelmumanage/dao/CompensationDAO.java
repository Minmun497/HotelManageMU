package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Compensation;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

public class CompensationDAO {

    private static final String SELECT_JOIN =
            "SELECT db.id, db.dat_phong_id, db.phong_id, db.thiet_bi_id, db.so_luong, db.don_gia, "
            + "t.ten_thiet_bi, t.loai AS loai_thiet_bi, p.so_phong "
            + "FROM den_bu db "
            + "JOIN thiet_bi t ON db.thiet_bi_id = t.id "
            + "JOIN phong p ON db.phong_id = p.id ";

    private Compensation doc(ResultSet rs) throws SQLException {
        Compensation c = new Compensation();
        c.setId(rs.getInt("id"));
        c.setDatPhongId(rs.getInt("dat_phong_id"));
        c.setPhongId(rs.getInt("phong_id"));
        c.setThietBiId(rs.getInt("thiet_bi_id"));
        c.setSoLuong(rs.getInt("so_luong"));
        c.setDonGia(rs.getLong("don_gia"));
        c.setTenThietBi(rs.getString("ten_thiet_bi"));
        c.setLoaiThietBi(rs.getString("loai_thiet_bi"));
        c.setSoPhong(rs.getString("so_phong"));
        return c;
    }

    public List<Compensation> layTheoDatPhong(int datPhongId) throws SQLException {
        List<Compensation> ds = new ArrayList<>();
        String sql = SELECT_JOIN + "WHERE db.dat_phong_id = ? ORDER BY db.id ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ds.add(doc(rs));
                }
            }
        }
        return ds;
    }

    public long tongTienTheoDatPhong(int datPhongId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(so_luong * don_gia), 0) FROM den_bu WHERE dat_phong_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getLong(1) : 0;
            }
        }
    }

    /**
     * Thêm khoản đền bù vào bảng den_bu (đúng 5 cột không tính id)
     * và tùy chọn cập nhật tinh_trang / ghi_chu trong phong_thiet_bi.
     */
    public String themVaCapNhat(Compensation d, String tinhTrangPhongMoi,
                                String ghiChuMacDinh, int soLuongToiDa) throws SQLException {
        if (d.getSoLuong() <= 0) {
            return "Số lượng đền bù phải lớn hơn 0";
        }
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                // 1. Khóa đơn đặt phòng để kiểm tra trạng thái hợp lệ
                int phongHienTaiId;
                String sqlDp = "SELECT trang_thai, phong_id FROM dat_phong WHERE id = ? FOR UPDATE";
                try (PreparedStatement ps = conn.prepareStatement(sqlDp)) {
                    ps.setInt(1, d.getDatPhongId());
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return "Không tìm thấy đơn đặt phòng";
                        }
                        String tt = rs.getString("trang_thai");
                        if (!"DA_NHAN_PHONG".equals(tt) && !"DA_TRA_PHONG".equals(tt)) {
                            conn.rollback();
                            return "Chỉ lập đền bù cho đơn đang lưu trú hoặc đã trả phòng";
                        }
                        phongHienTaiId = rs.getInt("phong_id");
                    }
                }

                // Kiểm tra phòng thuộc đơn (phòng hiện tại hoặc từng ở trong lich_su_phong)
                if (d.getPhongId() != phongHienTaiId && !phongTrongLichSu(conn, d.getDatPhongId(), d.getPhongId())) {
                    conn.rollback();
                    return "Thiết bị không thuộc các phòng của đơn đặt phòng này";
                }

                // 2. Chặn lập thêm nếu hóa đơn đã thanh toán
                if (hoaDonDaThanhToan(conn, d.getDatPhongId())) {
                    conn.rollback();
                    return "Hóa đơn đã thanh toán, không thể lập thêm khoản đền bù";
                }

                // 3. Đọc trực tiếp phong_thiet_bi.so_luong và thiet_bi.don_gia từ DB
                int soLuongTrongPhong;
                long donGia;
                String sqlTb = "SELECT pt.so_luong, t.don_gia "
                        + "FROM phong_thiet_bi pt "
                        + "JOIN thiet_bi t ON pt.thiet_bi_id = t.id "
                        + "WHERE pt.phong_id = ? AND pt.thiet_bi_id = ? FOR UPDATE";
                try (PreparedStatement ps = conn.prepareStatement(sqlTb)) {
                    ps.setInt(1, d.getPhongId());
                    ps.setInt(2, d.getThietBiId());
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return "Thiết bị không tồn tại trong phòng này";
                        }
                        soLuongTrongPhong = rs.getInt("so_luong");
                        donGia = rs.getLong("don_gia");
                    }
                }
                if (donGia <= 0) {
                    conn.rollback();
                    return "Thiết bị chưa có đơn giá đền bù (giá = 0), không thể lập đền bù";
                }
                d.setDonGia(donGia);

                // 4. Chặn tổng số lượng vượt quá số lượng thiết bị hiện có theo (đơn + phòng + thiết bị)
                String sqlDaGhi = "SELECT COALESCE(SUM(so_luong), 0) FROM den_bu "
                        + "WHERE dat_phong_id = ? AND phong_id = ? AND thiet_bi_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sqlDaGhi)) {
                    ps.setInt(1, d.getDatPhongId());
                    ps.setInt(2, d.getPhongId());
                    ps.setInt(3, d.getThietBiId());
                    try (ResultSet rs = ps.executeQuery()) {
                        int daGhi = rs.next() ? rs.getInt(1) : 0;
                        if (daGhi + d.getSoLuong() > soLuongTrongPhong) {
                            conn.rollback();
                            return "Tổng số lượng đền bù vượt quá số lượng thiết bị trong phòng (hiện có: "
                                    + soLuongTrongPhong + ", đã ghi nhận trong đơn: " + daGhi + ")";
                        }
                    }
                }

                // 4. Lưu vào den_bu (chỉ dùng các cột có trong schema.sql)
                String sqlInsert = "INSERT INTO den_bu "
                        + "(dat_phong_id, phong_id, thiet_bi_id, so_luong, don_gia) "
                        + "VALUES (?, ?, ?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(sqlInsert)) {
                    ps.setInt(1, d.getDatPhongId());
                    ps.setInt(2, d.getPhongId());
                    ps.setInt(3, d.getThietBiId());
                    ps.setInt(4, d.getSoLuong());
                    ps.setLong(5, d.getDonGia());
                    ps.executeUpdate();
                }

                // 5. Đồng bộ tình trạng & ghi chú sang bảng phong_thiet_bi (TOT / HONG / DANG_SUA)
                if (tinhTrangPhongMoi != null) {
                    String sqlUpd = "UPDATE phong_thiet_bi "
                            + "SET tinh_trang = ?, ghi_chu = COALESCE(NULLIF(ghi_chu, ''), ?) "
                            + "WHERE phong_id = ? AND thiet_bi_id = ?";
                    try (PreparedStatement ps = conn.prepareStatement(sqlUpd)) {
                        ps.setString(1, tinhTrangPhongMoi);
                        if (ghiChuMacDinh == null || ghiChuMacDinh.isBlank()) {
                            ps.setNull(2, Types.VARCHAR);
                        } else {
                            ps.setString(2, ghiChuMacDinh);
                        }
                        ps.setInt(3, d.getPhongId());
                        ps.setInt(4, d.getThietBiId());
                        ps.executeUpdate();
                    }
                }

                conn.commit();
                return null;
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
        }
    }

    public String xoa(int id, int datPhongId) throws SQLException {
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                // 1. Khóa đơn đặt phòng và kiểm tra trạng thái hợp lệ
                String sqlDp = "SELECT trang_thai FROM dat_phong WHERE id = ? FOR UPDATE";
                try (PreparedStatement ps = conn.prepareStatement(sqlDp)) {
                    ps.setInt(1, datPhongId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return "Không tìm thấy đơn đặt phòng";
                        }
                        String tt = rs.getString("trang_thai");
                        if (!"DA_NHAN_PHONG".equals(tt) && !"DA_TRA_PHONG".equals(tt)) {
                            conn.rollback();
                            return "Chỉ xóa khoản đền bù cho đơn đang lưu trú hoặc đã trả phòng";
                        }
                    }
                }

                // 2. Chặn xóa nếu hóa đơn đã thanh toán
                if (hoaDonDaThanhToan(conn, datPhongId)) {
                    conn.rollback();
                    return "Hóa đơn đã thanh toán, không thể xóa khoản đền bù";
                }

                // 3. Lấy phong_id, thiet_bi_id trước khi xóa
                int phongId;
                int thietBiId;
                String sqlTim = "SELECT phong_id, thiet_bi_id FROM den_bu WHERE id = ? AND dat_phong_id = ? FOR UPDATE";
                try (PreparedStatement ps = conn.prepareStatement(sqlTim)) {
                    ps.setInt(1, id);
                    ps.setInt(2, datPhongId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return "Không tìm thấy biên bản đền bù cần xóa";
                        }
                        phongId = rs.getInt("phong_id");
                        thietBiId = rs.getInt("thiet_bi_id");
                    }
                }

                String sql = "DELETE FROM den_bu WHERE id = ? AND dat_phong_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, id);
                    ps.setInt(2, datPhongId);
                    if (ps.executeUpdate() == 0) {
                        conn.rollback();
                        return "Không tìm thấy biên bản đền bù cần xóa";
                    }
                }

                // 4. Hết dòng đền bù cho phòng + thiết bị này trong đơn thì trả tinh_trang về TOT
                String sqlCon = "SELECT COUNT(*) FROM den_bu WHERE dat_phong_id = ? AND phong_id = ? AND thiet_bi_id = ?";
                int conLai;
                try (PreparedStatement ps = conn.prepareStatement(sqlCon)) {
                    ps.setInt(1, datPhongId);
                    ps.setInt(2, phongId);
                    ps.setInt(3, thietBiId);
                    try (ResultSet rs = ps.executeQuery()) {
                        conLai = rs.next() ? rs.getInt(1) : 0;
                    }
                }
                if (conLai == 0) {
                    String sqlTot = "UPDATE phong_thiet_bi SET tinh_trang = 'TOT' WHERE phong_id = ? AND thiet_bi_id = ?";
                    try (PreparedStatement ps = conn.prepareStatement(sqlTot)) {
                        ps.setInt(1, phongId);
                        ps.setInt(2, thietBiId);
                        ps.executeUpdate();
                    }
                }

                conn.commit();
                return null;
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
        }
    }

    private boolean phongTrongLichSu(Connection conn, int datPhongId, int phongId) throws SQLException {
        String sql = "SELECT 1 FROM lich_su_phong WHERE dat_phong_id = ? AND phong_id = ? LIMIT 1";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            ps.setInt(2, phongId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    private boolean hoaDonDaThanhToan(Connection conn, int datPhongId) throws SQLException {
        String sql = "SELECT trang_thai FROM hoa_don WHERE dat_phong_id = ? FOR UPDATE";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && "DA_THANH_TOAN".equals(rs.getString("trang_thai"));
            }
        }
    }
}
