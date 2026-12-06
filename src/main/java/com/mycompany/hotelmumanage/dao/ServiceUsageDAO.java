package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.ServiceUsage;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ServiceUsageDAO {

    // Thêm một dòng sử dụng dịch vụ. Trả về false nếu không thỏa điều kiện (không thêm gì).
    public boolean them(int datPhongId, int dichVuId, int soLuong, String ghiChu) throws SQLException {
        String sql = "INSERT INTO dich_vu_su_dung (dat_phong_id, dich_vu_id, so_luong, don_gia, ngay_su_dung, ghi_chu) "
                + "SELECT d.id, v.id, ?, v.don_gia, CURDATE(), ? FROM dat_phong d, dich_vu v "
                + "WHERE d.id = ? AND d.trang_thai = 'DA_NHAN_PHONG' "
                + "AND v.id = ? AND v.dang_ban = 1 AND v.loai = 'PHONG'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, soLuong);
            ps.setString(2, ghiChu);
            ps.setInt(3, datPhongId);
            ps.setInt(4, dichVuId);
            return ps.executeUpdate() > 0;
        }
    }

    public List<ServiceUsage> layTheoDatPhong(int datPhongId) throws SQLException {
        String sql = "SELECT u.*, v.ten_dich_vu FROM dich_vu_su_dung u "
                + "JOIN dich_vu v ON u.dich_vu_id = v.id WHERE u.dat_phong_id = ? ORDER BY u.id";
        List<ServiceUsage> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ServiceUsage u = new ServiceUsage();
                    u.setId(rs.getInt("id"));
                    u.setDatPhongId(rs.getInt("dat_phong_id"));
                    u.setDichVuId(rs.getInt("dich_vu_id"));
                    u.setSoLuong(rs.getInt("so_luong"));
                    u.setNgaySuDung(rs.getDate("ngay_su_dung").toLocalDate());
                    u.setGhiChu(rs.getString("ghi_chu"));
                    u.setTrangThai(rs.getString("trang_thai"));
                    u.setTenDichVu(rs.getString("ten_dich_vu"));
                    u.setDonGia(rs.getLong("don_gia"));
                    ds.add(u);
                }
            }
        }
        return ds;
    }

    // Xóa một dòng (nhập nhầm), chỉ khi khách vẫn đang ở
    public boolean xoa(int id, int datPhongId) throws SQLException {
        String sql = "DELETE u FROM dich_vu_su_dung u JOIN dat_phong d ON u.dat_phong_id = d.id "
                + "WHERE u.id = ? AND u.dat_phong_id = ? AND d.trang_thai = 'DA_NHAN_PHONG'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.setInt(2, datPhongId);
            return ps.executeUpdate() > 0;
        }
    }
}