package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List; 
import java.time.LocalDate;
import java.time.LocalDateTime;

public class BookingDAO {

    // Trả về true nếu đặt được, false nếu phòng không còn trống (hoặc không đặt được)
    public boolean taoDatPhong(Booking b, int taiKhoanId) throws SQLException {
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                // 1. Khóa dòng phòng, kiểm tra là phòng qua đêm và không bảo trì
                String sqlKhoa = "SELECT p.trang_thai, l.hinh_thuc FROM phong p "
                        + "JOIN loai_phong l ON p.loai_phong_id = l.id WHERE p.id = ? FOR UPDATE";
                try (PreparedStatement ps = c.prepareStatement(sqlKhoa)) {
                    ps.setInt(1, b.getPhongId());
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()
                                || "BAO_TRI".equals(rs.getString("trang_thai"))
                                || !"QUA_DEM".equals(rs.getString("hinh_thuc"))) {
                            c.rollback();
                            return false;
                        }
                    }
                }

                // 2. Kiểm tra có đặt phòng nào chồng khoảng ngày không
                String sqlTrung = "SELECT COUNT(*) FROM dat_phong WHERE phong_id = ? "
                        + "AND trang_thai IN ('CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DA_NHAN_PHONG') "
                        + "AND ngay_den < ? AND ngay_di > ?";
                try (PreparedStatement ps = c.prepareStatement(sqlTrung)) {
                    ps.setInt(1, b.getPhongId());
                    ps.setTimestamp(2, Timestamp.valueOf(b.getNgayDi()));
                    ps.setTimestamp(3, Timestamp.valueOf(b.getNgayDen()));
                    try (ResultSet rs = ps.executeQuery()) {
                        rs.next();
                        if (rs.getInt(1) > 0) {
                            c.rollback();
                            return false;
                        }
                    }
                }

                // 3. Thêm đặt phòng (khách đặt thì chờ xác nhận, nhân viên tạo thì xác nhận luôn)
                boolean laKhach = "KHACH".equals(b.getNguon());
                String nguon = laKhach ? "KHACH" : "LE_TAN";
                String trangThai = laKhach ? "CHO_XAC_NHAN" : "DA_XAC_NHAN";
                String sqlThem = "INSERT INTO dat_phong (khach_hang_id, phong_id, nhan_vien_id, "
                        + "ngay_den, ngay_di, tien_coc, trang_thai, nguon) "
                        + "VALUES (?, ?, (SELECT id FROM nhan_vien WHERE tai_khoan_id = ?), ?, ?, ?, ?, ?)";
                try (PreparedStatement ps = c.prepareStatement(sqlThem)) {
                    ps.setInt(1, b.getKhachHangId());
                    ps.setInt(2, b.getPhongId());
                    ps.setInt(3, taiKhoanId);
                    ps.setTimestamp(4, Timestamp.valueOf(b.getNgayDen()));
                    ps.setTimestamp(5, Timestamp.valueOf(b.getNgayDi()));
                    ps.setLong(6, b.getTienCoc());
                    ps.setString(7, trangThai);
                    ps.setString(8, nguon);
                    ps.executeUpdate();
                }

                c.commit();
                return true;
            } catch (SQLException e) {
                c.rollback();
                throw e;
            }
        }
    }
    
    private static final String SELECT_JOIN = "SELECT d.*, k.ho_ten, p.so_phong, "
            + "(d.trang_thai = 'DA_XAC_NHAN' AND DATE(d.ngay_den) < CURDATE()) AS qua_ngay_den "
            + "FROM dat_phong d "
            + "JOIN khach_hang k ON d.khach_hang_id = k.id "
            + "JOIN phong p ON d.phong_id = p.id ";

    private Booking doc(ResultSet rs) throws SQLException {
        Booking b = new Booking();
        b.setId(rs.getInt("id"));
        b.setKhachHangId(rs.getInt("khach_hang_id"));
        b.setPhongId(rs.getInt("phong_id"));
        int nv = rs.getInt("nhan_vien_id");
        b.setNhanVienId(rs.wasNull() ? null : nv);
        b.setNgayDen(rs.getTimestamp("ngay_den").toLocalDateTime());
        b.setNgayDi(rs.getTimestamp("ngay_di").toLocalDateTime());
        b.setTienCoc(rs.getLong("tien_coc"));
        b.setTrangThai(rs.getString("trang_thai"));
        b.setNguon(rs.getString("nguon"));
        b.setTenKhach(rs.getString("ho_ten"));
        b.setSoPhong(rs.getString("so_phong"));
        b.setQuaNgayDen(rs.getBoolean("qua_ngay_den"));
        return b;
    }

    public Booking layTheoId(int id) throws SQLException {
        String sql = SELECT_JOIN + "WHERE d.id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? doc(rs) : null;
            }
        }
    }

    public List<Booking> timKiem(String trangThai) throws SQLException {
        String sql = SELECT_JOIN
                + (trangThai.isEmpty() ? "" : "WHERE d.trang_thai = ? ")
                + "ORDER BY d.id DESC";
        List<Booking> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            if (!trangThai.isEmpty()) ps.setString(1, trangThai);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ds.add(doc(rs));
                }
            }
        }
        return ds;
    }

    public List<Booking> timTheoKhach(int khachHangId) throws SQLException {
        String sql = SELECT_JOIN + "WHERE d.khach_hang_id = ? ORDER BY d.id DESC";
        List<Booking> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, khachHangId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ds.add(doc(rs));
                }
            }
        }
        return ds;
    }

    public boolean huyDonCuaKhach(int datPhongId, int khachHangId) throws SQLException {
        String sql = "UPDATE dat_phong SET trang_thai = 'HUY' WHERE id = ? AND khach_hang_id = ? AND trang_thai = 'CHO_XAC_NHAN'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            ps.setInt(2, khachHangId);
            return ps.executeUpdate() > 0;
        }
    }

    public int demDonChoXacNhan(int khachHangId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM dat_phong WHERE khach_hang_id = ? AND trang_thai = 'CHO_XAC_NHAN'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, khachHangId);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }

// Đổi trạng thái chỉ khi trạng thái hiện tại nằm trong danh sách cho phép. Trả về true nếu đổi được.
    public boolean doiTrangThai(int id, String trangThaiMoi, String... trangThaiCu) throws SQLException {
    StringBuilder in = new StringBuilder();
    for (int i = 0; i < trangThaiCu.length; i++) in.append(i == 0 ? "?" : ",?");
    String sql = "UPDATE dat_phong SET trang_thai = ? WHERE id = ? AND trang_thai IN (" + in + ")";
    try (Connection c = DBConnection.getConnection();
         PreparedStatement ps = c.prepareStatement(sql)) {
        ps.setString(1, trangThaiMoi);
        ps.setInt(2, id);
        for (int i = 0; i < trangThaiCu.length; i++) ps.setString(3 + i, trangThaiCu[i]);
        return ps.executeUpdate() > 0;
    }
    }
    
    // Trả về null nếu nhận phòng thành công, ngược lại trả về câu báo lỗi.
    public String nhanPhong(int datPhongId) throws SQLException {
    try (Connection c = DBConnection.getConnection()) {
        c.setAutoCommit(false);
        try {
            String loi = null;
            int phongId = 0;
            long donGia = 0;

            // 1. Khóa đặt phòng + phòng, lấy thông tin để kiểm tra
            String sql = "SELECT d.phong_id, d.trang_thai, d.ngay_den, d.ngay_di, "
                    + "p.trang_thai AS tt_phong, l.don_gia "
                    + "FROM dat_phong d JOIN phong p ON d.phong_id = p.id "
                    + "JOIN loai_phong l ON p.loai_phong_id = l.id WHERE d.id = ? FOR UPDATE";
            try (PreparedStatement ps = c.prepareStatement(sql)) {
                ps.setInt(1, datPhongId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        loi = "Không tìm thấy đặt phòng";
                    } else {
                        LocalDate homNay = LocalDate.now();
                        LocalDate ngayDen = rs.getTimestamp("ngay_den").toLocalDateTime().toLocalDate();
                        LocalDate ngayDi = rs.getTimestamp("ngay_di").toLocalDateTime().toLocalDate();
                        if (!"DA_XAC_NHAN".equals(rs.getString("trang_thai"))) {
                            loi = "Chỉ nhận phòng được với đặt phòng đã xác nhận";
                        } else if (homNay.isBefore(ngayDen)) {
                            loi = "Chưa đến ngày nhận phòng";
                        } else if (!homNay.isBefore(ngayDi)) {
                            loi = "Đã quá ngày trả phòng";
                        } else if (!"TRONG".equals(rs.getString("tt_phong"))) {
                            loi = "Phòng chưa sẵn sàng để nhận (đang có khách, đang dọn hoặc bảo trì)";
                        }
                        phongId = rs.getInt("phong_id");
                        donGia = rs.getLong("don_gia");
                    }
                }
            }
            if (loi != null) {
                c.rollback();
                return loi;
            }

            // 2. Đổi trạng thái đặt phòng và phòng
            try (PreparedStatement ps = c.prepareStatement(
                    "UPDATE dat_phong SET trang_thai = 'DA_NHAN_PHONG' WHERE id = ?")) {
                ps.setInt(1, datPhongId);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = c.prepareStatement(
                    "UPDATE phong SET trang_thai = 'DANG_O' WHERE id = ?")) {
                ps.setInt(1, phongId);
                ps.executeUpdate();
            }

            // 3. Ghi lịch sử ở: giờ nhận thực tế, giá một đêm lúc này, chưa có giờ trả
            try (PreparedStatement ps = c.prepareStatement(
                    "INSERT INTO lich_su_phong (dat_phong_id, phong_id, tu_ngay, don_gia) VALUES (?, ?, ?, ?)")) {
                ps.setInt(1, datPhongId);
                ps.setInt(2, phongId);
                ps.setTimestamp(3, Timestamp.valueOf(LocalDateTime.now()));
                ps.setLong(4, donGia);
                ps.executeUpdate();
            }

            c.commit();
            return null;
        } catch (SQLException e) {
            c.rollback();
            throw e;
        }
    }
    }

// Trả về null nếu trả phòng thành công, ngược lại trả về câu báo lỗi.
    public String traPhong(int datPhongId) throws SQLException {
    try (Connection c = DBConnection.getConnection()) {
        c.setAutoCommit(false);
        try {
            String loi = null;
            int phongId = 0;

            try (PreparedStatement ps = c.prepareStatement(
                    "SELECT phong_id, trang_thai FROM dat_phong WHERE id = ? FOR UPDATE")) {
                ps.setInt(1, datPhongId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        loi = "Không tìm thấy đặt phòng";
                    } else if (!"DA_NHAN_PHONG".equals(rs.getString("trang_thai"))) {
                        loi = "Chỉ trả phòng được với đặt phòng đang ở";
                    } else {
                        phongId = rs.getInt("phong_id");
                    }
                }
            }
            if (loi != null) {
                c.rollback();
                return loi;
            }

            try (PreparedStatement ps = c.prepareStatement(
                    "UPDATE dat_phong SET trang_thai = 'DA_TRA_PHONG' WHERE id = ?")) {
                ps.setInt(1, datPhongId);
                ps.executeUpdate();
            }
                        // Tạo hóa đơn trong cùng transaction với việc trả phòng
            try (PreparedStatement ps = c.prepareStatement(
                    "INSERT IGNORE INTO hoa_don (dat_phong_id) "
                    + "SELECT id FROM dat_phong WHERE id = ? AND trang_thai = 'DA_TRA_PHONG'")) {
                ps.setInt(1, datPhongId);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = c.prepareStatement(
                    "UPDATE phong SET trang_thai = 'DANG_DON_DEP' WHERE id = ?")) {
                ps.setInt(1, phongId);
                ps.executeUpdate();
            }
            // Điền giờ trả vào dòng lịch sử đang mở (den_ngay còn trống)
            try (PreparedStatement ps = c.prepareStatement(
                    "UPDATE lich_su_phong SET den_ngay = ? WHERE dat_phong_id = ? AND den_ngay IS NULL")) {
                ps.setTimestamp(1, Timestamp.valueOf(LocalDateTime.now()));
                ps.setInt(2, datPhongId);
                ps.executeUpdate();
            }

            c.commit();
            return null;
        } catch (SQLException e) {
            c.rollback();
            throw e;
        }
    }
    }
}