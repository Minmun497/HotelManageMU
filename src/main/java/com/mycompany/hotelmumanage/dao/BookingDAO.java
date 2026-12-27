package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    public boolean taoDatPhong(Booking b, int taiKhoanId) throws SQLException {
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                String sqlKhoa = "SELECT p.trang_thai, l.hinh_thuc FROM phong p "
                        + "JOIN loai_phong l ON p.loai_phong_id = l.id WHERE p.id = ? FOR UPDATE";
                try (PreparedStatement ps = c.prepareStatement(sqlKhoa)) {
                    ps.setInt(1, b.getPhongId());
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next() || "BAO_TRI".equals(rs.getString("trang_thai"))) {
                            c.rollback();
                            return false;
                        }
                    }
                }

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

                boolean laKhach = "KHACH".equals(b.getNguon());
                String nguon = "LE_TAN";
                String trangThai = "DA_XAC_NHAN";
                if (laKhach) {
                    nguon = "KHACH";
                    trangThai = "CHO_XAC_NHAN";
                }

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
        if (rs.wasNull()) {
            b.setNhanVienId(null);
        } else {
            b.setNhanVienId(nv);
        }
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
                if (rs.next()) {
                    return doc(rs);
                }
                return null;
            }
        }
    }

    public List<Booking> timKiem(String trangThai) throws SQLException {
        String dieuKien = "";
        if (!trangThai.isEmpty()) {
            dieuKien = "WHERE d.trang_thai = ? ";
        }
        String sql = SELECT_JOIN + dieuKien + "ORDER BY d.id DESC";
        List<Booking> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            if (!trangThai.isEmpty()) {
                ps.setString(1, trangThai);
            }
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

    public int demTatCaDonChoXacNhan() throws SQLException {
        String sql = "SELECT COUNT(*) FROM dat_phong WHERE trang_thai = 'CHO_XAC_NHAN'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            rs.next();
            return rs.getInt(1);
        }
    }

    public boolean xacNhanDon(int id, int taiKhoanId) throws SQLException {
        String sql = "UPDATE dat_phong SET trang_thai = 'DA_XAC_NHAN', "
                + "nhan_vien_id = COALESCE(nhan_vien_id, (SELECT id FROM nhan_vien WHERE tai_khoan_id = ?)) "
                + "WHERE id = ? AND trang_thai = 'CHO_XAC_NHAN'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, taiKhoanId);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean doiTrangThai(int id, String trangThaiMoi, String... trangThaiCu) throws SQLException {
        StringBuilder in = new StringBuilder();
        for (int i = 0; i < trangThaiCu.length; i++) {
            if (i == 0) {
                in.append("?");
            } else {
                in.append(",?");
            }
        }
        String sql = "UPDATE dat_phong SET trang_thai = ? WHERE id = ? AND trang_thai IN (" + in + ")";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, trangThaiMoi);
            ps.setInt(2, id);
            for (int i = 0; i < trangThaiCu.length; i++) {
                ps.setString(3 + i, trangThaiCu[i]);
            }
            return ps.executeUpdate() > 0;
        }
    }

    // Chỉ cho nhận phòng trong ngày đặt (qua đêm: [ngày đến, ngày đi); theo giờ: đúng ngày họp)
    public String nhanPhong(int datPhongId) throws SQLException {
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                String loi = null;
                int phongId = 0;
                long donGia = 0;
                LocalDateTime ngayDenCu = null;
                LocalDateTime ngayDiCu = null;

                String sql = "SELECT d.phong_id, d.trang_thai, d.ngay_den, d.ngay_di, "
                        + "p.trang_thai AS tt_phong, l.don_gia, l.hinh_thuc "
                        + "FROM dat_phong d JOIN phong p ON d.phong_id = p.id "
                        + "JOIN loai_phong l ON p.loai_phong_id = l.id WHERE d.id = ? FOR UPDATE";
                try (PreparedStatement ps = c.prepareStatement(sql)) {
                    ps.setInt(1, datPhongId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            loi = "Không tìm thấy đặt phòng";
                        } else {
                            phongId = rs.getInt("phong_id");
                            donGia = rs.getLong("don_gia");
                            ngayDenCu = rs.getTimestamp("ngay_den").toLocalDateTime();
                            ngayDiCu = rs.getTimestamp("ngay_di").toLocalDateTime();
                            String hinhThuc = rs.getString("hinh_thuc");

                            LocalDate homNay = LocalDate.now();
                            Booking kiemTra = new Booking();
                            kiemTra.setNgayDen(ngayDenCu);
                            kiemTra.setNgayDi(ngayDiCu);
                            boolean hopLeNgay = "THEO_GIO".equals(hinhThuc)
                                    ? homNay.equals(ngayDenCu.toLocalDate())
                                    : kiemTra.isDenNgayNhan();

                            if (!"DA_XAC_NHAN".equals(rs.getString("trang_thai"))) {
                                loi = "Chỉ nhận phòng được với đặt phòng đã xác nhận";
                            } else if (!hopLeNgay) {
                                if (homNay.isBefore(ngayDenCu.toLocalDate())) {
                                    loi = "Chưa đến ngày nhận phòng (ngày nhận: "
                                            + ngayDenCu.toLocalDate().format(DateTimeFormatter.ofPattern("dd/MM/yyyy"))
                                            + ")";
                                } else {
                                    loi = "Đã ngoài thời gian đặt phòng, không thể nhận phòng";
                                }
                            } else if (!"TRONG".equals(rs.getString("tt_phong"))) {
                                loi = "Phòng chưa sẵn sàng để nhận (đang có khách, đang dọn hoặc bảo trì)";
                            }
                        }
                    }
                }
                if (loi != null) {
                    c.rollback();
                    return loi;
                }

                LocalDateTime bayGio = LocalDateTime.now();
                LocalDateTime ngayDiMoi = ngayDiCu;
                if (!ngayDiMoi.isAfter(bayGio)) {
                    long phutThue = Duration.between(ngayDenCu, ngayDiCu).toMinutes();
                    if (phutThue <= 0) {
                        phutThue = 60;
                    }
                    ngayDiMoi = bayGio.plusMinutes(phutThue);
                }

                try (PreparedStatement ps = c.prepareStatement(
                        "UPDATE dat_phong SET trang_thai = 'DA_NHAN_PHONG', ngay_den = ?, ngay_di = ? WHERE id = ?")) {
                    ps.setTimestamp(1, Timestamp.valueOf(bayGio));
                    ps.setTimestamp(2, Timestamp.valueOf(ngayDiMoi));
                    ps.setInt(3, datPhongId);
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = c.prepareStatement(
                        "UPDATE phong SET trang_thai = 'DANG_O' WHERE id = ?")) {
                    ps.setInt(1, phongId);
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = c.prepareStatement(
                        "INSERT INTO lich_su_phong (dat_phong_id, phong_id, tu_ngay, don_gia) VALUES (?, ?, ?, ?)")) {
                    ps.setInt(1, datPhongId);
                    ps.setInt(2, phongId);
                    ps.setTimestamp(3, Timestamp.valueOf(bayGio));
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

    public String traPhong(int datPhongId) throws SQLException {
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                String loi = null;
                int phongId = 0;
                LocalDateTime ngayDen = null;

                try (PreparedStatement ps = c.prepareStatement(
                        "SELECT phong_id, trang_thai, ngay_den FROM dat_phong WHERE id = ? FOR UPDATE")) {
                    ps.setInt(1, datPhongId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            loi = "Không tìm thấy đặt phòng";
                        } else if (!"DA_NHAN_PHONG".equals(rs.getString("trang_thai"))) {
                            loi = "Chỉ trả phòng được với đặt phòng đang ở";
                        } else {
                            phongId = rs.getInt("phong_id");
                            ngayDen = rs.getTimestamp("ngay_den").toLocalDateTime();
                        }
                    }
                }
                if (loi != null) {
                    c.rollback();
                    return loi;
                }

                LocalDateTime thoiGianTra = LocalDateTime.now();
                if (!thoiGianTra.isAfter(ngayDen)) {
                    thoiGianTra = ngayDen.plusMinutes(1);
                }

                try (PreparedStatement ps = c.prepareStatement(
                        "UPDATE dat_phong SET trang_thai = 'DA_TRA_PHONG', ngay_di = ? WHERE id = ?")) {
                    ps.setTimestamp(1, Timestamp.valueOf(thoiGianTra));
                    ps.setInt(2, datPhongId);
                    ps.executeUpdate();
                }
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
                try (PreparedStatement ps = c.prepareStatement(
                        "UPDATE lich_su_phong SET den_ngay = ? WHERE dat_phong_id = ? AND den_ngay IS NULL")) {
                    ps.setTimestamp(1, Timestamp.valueOf(thoiGianTra));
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
