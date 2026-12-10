package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.util.DBConnection;
import com.mycompany.hotelmumanage.util.GioQuyDinh;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;

public class ExtensionDAO {

    public static final String LOI_TRUNG_PHONG =
            "Phòng đã có người đặt trong khoảng gia hạn, không thể gia hạn tại phòng này";

    // Gia hạn lưu trú tại cùng phòng (đợt 1). Trả về null nếu thành công, ngược lại trả về câu báo lỗi.
    public String giaHan(int datPhongId, LocalDate ngayDiMoi, int taiKhoanId) throws SQLException {
        if (ngayDiMoi == null) {
            return "Ngày đi mới không hợp lệ";
        }

        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                int phongId;
                String trangThai;
                LocalDateTime ngayDiCu;

                // a. Khóa dòng đặt phòng và kiểm tra trạng thái
                String sqlKhoaDatPhong = "SELECT phong_id, trang_thai, ngay_di FROM dat_phong WHERE id = ? FOR UPDATE";
                try (PreparedStatement ps = c.prepareStatement(sqlKhoaDatPhong)) {
                    ps.setInt(1, datPhongId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            c.rollback();
                            return "Đặt phòng không tồn tại";
                        }
                        phongId = rs.getInt("phong_id");
                        trangThai = rs.getString("trang_thai");
                        ngayDiCu = rs.getTimestamp("ngay_di").toLocalDateTime();
                    }
                }

                if (!"DA_NHAN_PHONG".equals(trangThai)) {
                    c.rollback();
                    return "Chỉ gia hạn được khách đang ở";
                }

                // b. Ngày đi mới theo giờ trả quy định phải sau ngày đi hiện tại
                LocalDateTime ngayDiMoiDt = ngayDiMoi.atTime(GioQuyDinh.GIO_TRA, 0);
                if (!ngayDiMoiDt.isAfter(ngayDiCu)) {
                    c.rollback();
                    return "Ngày đi mới phải sau ngày đi hiện tại";
                }

                // c. Khóa dòng phòng để tránh tranh chấp đặt mới / gia hạn khác
                String sqlKhoaPhong = "SELECT id FROM phong WHERE id = ? FOR UPDATE";
                try (PreparedStatement ps = c.prepareStatement(sqlKhoaPhong)) {
                    ps.setInt(1, phongId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            c.rollback();
                            return "Phòng không tồn tại";
                        }
                    }
                }

                // d. Kiểm tra có đặt phòng khác chồng khoảng gia hạn không
                String sqlDemTrung = "SELECT COUNT(*) FROM dat_phong "
                        + "WHERE phong_id = ? AND id <> ? "
                        + "AND trang_thai IN ('CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DA_NHAN_PHONG') "
                        + "AND ngay_den < ? AND ngay_di > ?";
                try (PreparedStatement ps = c.prepareStatement(sqlDemTrung)) {
                    ps.setInt(1, phongId);
                    ps.setInt(2, datPhongId);
                    ps.setTimestamp(3, Timestamp.valueOf(ngayDiMoiDt));
                    ps.setTimestamp(4, Timestamp.valueOf(ngayDiCu));
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            c.rollback();
                            return LOI_TRUNG_PHONG;
                        }
                    }
                }

                // e. Cập nhật ngày đi mới và ghi lịch sử gia hạn
                String sqlCapNhatDatPhong = "UPDATE dat_phong SET ngay_di = ? "
                        + "WHERE id = ? AND trang_thai = 'DA_NHAN_PHONG'";
                try (PreparedStatement ps = c.prepareStatement(sqlCapNhatDatPhong)) {
                    ps.setTimestamp(1, Timestamp.valueOf(ngayDiMoiDt));
                    ps.setInt(2, datPhongId);
                    if (ps.executeUpdate() == 0) {
                        c.rollback();
                        return "Chỉ gia hạn được khách đang ở";
                    }
                }

                String sqlThemGiaHan = "INSERT INTO gia_han (dat_phong_id, ngay_di_cu, ngay_di_moi, nhan_vien_id, trang_thai) "
                        + "VALUES (?, ?, ?, (SELECT id FROM nhan_vien WHERE tai_khoan_id = ?), 'DA_XAC_NHAN')";
                try (PreparedStatement ps = c.prepareStatement(sqlThemGiaHan)) {
                    ps.setInt(1, datPhongId);
                    ps.setTimestamp(2, Timestamp.valueOf(ngayDiCu));
                    ps.setTimestamp(3, Timestamp.valueOf(ngayDiMoiDt));
                    ps.setInt(4, taiKhoanId);
                    ps.executeUpdate();
                }

                c.commit();
                return null;
            } catch (SQLException e) {
                try {
                    c.rollback();
                } catch (SQLException ex) {
                    e.addSuppressed(ex);
                }
                throw e;
            } finally {
                try {
                    c.setAutoCommit(true);
                } catch (SQLException ignored) {
                }
            }
        }
    }

    // Tìm 1 phòng tương đương (cùng loại, đang TRONG, không vướng đặt phòng đến ngayDiMoi). Chỉ đọc, không khóa.
    public Room timPhongTuongDuong(int datPhongId, LocalDate ngayDiMoi) throws SQLException {
        if (ngayDiMoi == null) {
            return null;
        }
        LocalDateTime ngayDiMoiDt = ngayDiMoi.atTime(GioQuyDinh.GIO_TRA, 0);

        try (Connection c = DBConnection.getConnection()) {
            int phongHienTaiId;
            int loaiPhongId;
            String sqlDon = "SELECT d.phong_id, p.loai_phong_id "
                    + "FROM dat_phong d JOIN phong p ON d.phong_id = p.id WHERE d.id = ?";
            try (PreparedStatement ps = c.prepareStatement(sqlDon)) {
                ps.setInt(1, datPhongId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        return null;
                    }
                    phongHienTaiId = rs.getInt("phong_id");
                    loaiPhongId = rs.getInt("loai_phong_id");
                }
            }

            String sqlTim = "SELECT p.id, p.so_phong, p.tang, p.trang_thai, p.loai_phong_id "
                    + "FROM phong p "
                    + "WHERE p.loai_phong_id = ? "
                    + "AND p.id <> ? "
                    + "AND p.trang_thai = 'TRONG' "
                    + "AND NOT EXISTS ( "
                    + "    SELECT 1 FROM dat_phong d "
                    + "    WHERE d.phong_id = p.id "
                    + "    AND d.trang_thai IN ('CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DA_NHAN_PHONG') "
                    + "    AND d.ngay_den < ? AND d.ngay_di > NOW() "
                    + ") "
                    + "ORDER BY p.so_phong LIMIT 1";
            try (PreparedStatement ps = c.prepareStatement(sqlTim)) {
                ps.setInt(1, loaiPhongId);
                ps.setInt(2, phongHienTaiId);
                ps.setTimestamp(3, Timestamp.valueOf(ngayDiMoiDt));
                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next()) {
                        return null;
                    }
                    Room r = new Room();
                    r.setId(rs.getInt("id"));
                    r.setSoPhong(rs.getString("so_phong"));
                    int tang = rs.getInt("tang");
                    r.setTang(rs.wasNull() ? null : tang);
                    r.setTrangThai(rs.getString("trang_thai"));
                    r.setLoaiPhongId(rs.getInt("loai_phong_id"));
                    return r;
                }
            }
        }
    }

    // Gia hạn kèm chuyển sang phòng tương đương. Trả về null nếu thành công, ngược lại trả về câu báo lỗi.
    public String giaHanChuyenPhong(int datPhongId, LocalDate ngayDiMoi, int phongMoiId, int taiKhoanId)
            throws SQLException {
        if (ngayDiMoi == null) {
            return "Ngày đi mới không hợp lệ";
        }

        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                int phongCuId;
                String trangThai;
                LocalDateTime ngayDiCu;

                // a. Khóa dòng đặt phòng và kiểm tra trạng thái
                String sqlKhoaDatPhong = "SELECT phong_id, trang_thai, ngay_di FROM dat_phong WHERE id = ? FOR UPDATE";
                try (PreparedStatement ps = c.prepareStatement(sqlKhoaDatPhong)) {
                    ps.setInt(1, datPhongId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            c.rollback();
                            return "Đặt phòng không tồn tại";
                        }
                        phongCuId = rs.getInt("phong_id");
                        trangThai = rs.getString("trang_thai");
                        ngayDiCu = rs.getTimestamp("ngay_di").toLocalDateTime();
                    }
                }

                if (!"DA_NHAN_PHONG".equals(trangThai)) {
                    c.rollback();
                    return "Chỉ gia hạn được khách đang ở";
                }

                // b. Ngày đi mới phải sau ngày đi cũ
                LocalDateTime ngayDiMoiDt = ngayDiMoi.atTime(GioQuyDinh.GIO_TRA, 0);
                if (!ngayDiMoiDt.isAfter(ngayDiCu)) {
                    c.rollback();
                    return "Ngày đi mới phải sau ngày đi hiện tại";
                }

                // c. Khóa 2 phòng theo thứ tự id tăng dần và kiểm tra điều kiện phòng mới
                if (phongMoiId <= 0 || phongMoiId == phongCuId) {
                    c.rollback();
                    return "Phòng đề xuất không còn phù hợp, vui lòng thử lại";
                }

                Integer loaiPhongCu = null;
                Integer loaiPhongMoi = null;
                String trangThaiPhongMoi = null;
                String sqlKhoaHaiPhong = "SELECT id, trang_thai, loai_phong_id FROM phong "
                        + "WHERE id IN (?, ?) ORDER BY id FOR UPDATE";
                try (PreparedStatement ps = c.prepareStatement(sqlKhoaHaiPhong)) {
                    ps.setInt(1, Math.min(phongCuId, phongMoiId));
                    ps.setInt(2, Math.max(phongCuId, phongMoiId));
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            int idPhong = rs.getInt("id");
                            if (idPhong == phongCuId) {
                                loaiPhongCu = rs.getInt("loai_phong_id");
                            } else if (idPhong == phongMoiId) {
                                loaiPhongMoi = rs.getInt("loai_phong_id");
                                trangThaiPhongMoi = rs.getString("trang_thai");
                            }
                        }
                    }
                }

                if (loaiPhongCu == null || loaiPhongMoi == null
                        || !loaiPhongCu.equals(loaiPhongMoi)
                        || !"TRONG".equals(trangThaiPhongMoi)) {
                    c.rollback();
                    return "Phòng đề xuất không còn phù hợp, vui lòng thử lại";
                }

                // d. Đếm đơn khác trên phòng mới chồng khoảng từ hiện tại tới ngày đi mới
                String sqlDemTrung = "SELECT COUNT(*) FROM dat_phong "
                        + "WHERE phong_id = ? "
                        + "AND trang_thai IN ('CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DA_NHAN_PHONG') "
                        + "AND ngay_den < ? AND ngay_di > NOW()";
                try (PreparedStatement ps = c.prepareStatement(sqlDemTrung)) {
                    ps.setInt(1, phongMoiId);
                    ps.setTimestamp(2, Timestamp.valueOf(ngayDiMoiDt));
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            c.rollback();
                            return "Phòng đề xuất vừa có người đặt, vui lòng thử lại";
                        }
                    }
                }

                                // e. Đổi phòng và ngày đi cho đơn
                String sqlDoiPhong = "UPDATE dat_phong SET phong_id = ?, ngay_di = ? "
                        + "WHERE id = ? AND trang_thai = 'DA_NHAN_PHONG'";
                try (PreparedStatement ps = c.prepareStatement(sqlDoiPhong)) {
                    ps.setInt(1, phongMoiId);
                    ps.setTimestamp(2, Timestamp.valueOf(ngayDiMoiDt));
                    ps.setInt(3, datPhongId);
                    if (ps.executeUpdate() == 0) {
                        c.rollback();
                        return "Không thể chuyển phòng, vui lòng thử lại";
                    }
                }

                // f. Đóng đoạn ở phòng cũ, mở đoạn ở phòng mới (giá lấy theo loại phòng mới)
                String sqlDongDoan = "UPDATE lich_su_phong SET den_ngay = NOW() "
                        + "WHERE dat_phong_id = ? AND den_ngay IS NULL";
                try (PreparedStatement ps = c.prepareStatement(sqlDongDoan)) {
                    ps.setInt(1, datPhongId);
                    ps.executeUpdate();
                }
                String sqlMoDoan = "INSERT INTO lich_su_phong (dat_phong_id, phong_id, tu_ngay, den_ngay, don_gia) "
                        + "SELECT ?, ?, NOW(), NULL, l.don_gia "
                        + "FROM phong p JOIN loai_phong l ON p.loai_phong_id = l.id WHERE p.id = ?";
                try (PreparedStatement ps = c.prepareStatement(sqlMoDoan)) {
                    ps.setInt(1, datPhongId);
                    ps.setInt(2, phongMoiId);
                    ps.setInt(3, phongMoiId);
                    if (ps.executeUpdate() == 0) {
                        c.rollback();
                        return "Không thể chuyển phòng, vui lòng thử lại";
                    }
                }

                // g. Phòng cũ chờ dọn, phòng mới có khách
                try (PreparedStatement ps = c.prepareStatement(
                        "UPDATE phong SET trang_thai = 'DANG_DON_DEP' WHERE id = ?")) {
                    ps.setInt(1, phongCuId);
                    ps.executeUpdate();
                }
                try (PreparedStatement ps = c.prepareStatement(
                        "UPDATE phong SET trang_thai = 'DANG_O' WHERE id = ?")) {
                    ps.setInt(1, phongMoiId);
                    ps.executeUpdate();
                }

                // h. Ghi lịch sử gia hạn
                String sqlThemGiaHan = "INSERT INTO gia_han (dat_phong_id, ngay_di_cu, ngay_di_moi, nhan_vien_id, trang_thai) "
                        + "VALUES (?, ?, ?, (SELECT id FROM nhan_vien WHERE tai_khoan_id = ?), 'DA_XAC_NHAN')";
                try (PreparedStatement ps = c.prepareStatement(sqlThemGiaHan)) {
                    ps.setInt(1, datPhongId);
                    ps.setTimestamp(2, Timestamp.valueOf(ngayDiCu));
                    ps.setTimestamp(3, Timestamp.valueOf(ngayDiMoiDt));
                    ps.setInt(4, taiKhoanId);
                    ps.executeUpdate();
                }
                c.commit();
                return null;
            } catch (SQLException e) {
                try {
                    c.rollback();
                } catch (SQLException ex) {
                    e.addSuppressed(ex);
                }
                throw e;
            } finally {
                try {
                    c.setAutoCommit(true);
                } catch (SQLException ignored) {
                }
            }
        }
    }

}
