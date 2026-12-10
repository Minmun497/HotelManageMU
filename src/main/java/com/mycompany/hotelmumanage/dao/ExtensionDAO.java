package com.mycompany.hotelmumanage.dao;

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
                            return "Phòng đã có người đặt trong khoảng gia hạn, không thể gia hạn tại phòng này";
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
}
