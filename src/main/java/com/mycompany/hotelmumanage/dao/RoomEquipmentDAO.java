package com.mycompany.hotelmumanage.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mycompany.hotelmumanage.model.RoomEquipment;
import com.mycompany.hotelmumanage.util.DBConnection;

public class RoomEquipmentDAO {

    // JOIN với thiet_bi để có tên và loại thiết bị
    private static final String SELECT_JOIN =
        "SELECT pt.*, t.ten_thiet_bi, t.loai, t.don_gia AS gia_den_bu "
        + "FROM phong_thiet_bi pt JOIN thiet_bi t ON pt.thiet_bi_id = t.id ";


    private RoomEquipment doc(ResultSet rs) throws SQLException {
        RoomEquipment r = new RoomEquipment();
        r.setId(rs.getInt("id"));
        r.setPhongId(rs.getInt("phong_id"));
        r.setThietBiId(rs.getInt("thiet_bi_id"));
        r.setSoLuong(rs.getInt("so_luong"));
        r.setTinhTrang(rs.getString("tinh_trang"));
        r.setGhiChu(rs.getString("ghi_chu"));
        r.setTenThietBi(rs.getString("ten_thiet_bi"));
        r.setLoai(rs.getString("loai"));
        r.setGiaDenBu(rs.getLong("gia_den_bu"));

        return r;
    }

    public List<RoomEquipment> layTheoPhong(int phongId) throws SQLException {
        List<RoomEquipment> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "WHERE pt.phong_id = ? ORDER BY t.ten_thiet_bi")) {
            ps.setInt(1, phongId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) ds.add(doc(rs));
            }
        }
        return ds;
    }

    public RoomEquipment layTheoId(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "WHERE pt.id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? doc(rs) : null;
            }
        }
    }

    // true nếu phòng này đã có thiết bị này (bảng có UNIQUE (phong_id, thiet_bi_id))
    public boolean daCoTrongPhong(int phongId, int thietBiId) throws SQLException {
        String sql = "SELECT 1 FROM phong_thiet_bi WHERE phong_id = ? AND thiet_bi_id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, phongId);
            ps.setInt(2, thietBiId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public void them(RoomEquipment r) throws SQLException {
        String sql = "INSERT INTO phong_thiet_bi (phong_id, thiet_bi_id, so_luong, tinh_trang, ghi_chu) VALUES (?,?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, r.getPhongId());
            ps.setInt(2, r.getThietBiId());
            ps.setInt(3, r.getSoLuong());
            ps.setString(4, r.getTinhTrang());
            ps.setString(5, r.getGhiChu());   // null thì MySQL lưu NULL
            ps.executeUpdate();
        }
    }

    // Chỉ sửa số lượng, tình trạng, ghi chú (không đổi phòng, không đổi thiết bị)
    public void sua(RoomEquipment r) throws SQLException {
        String sql = "UPDATE phong_thiet_bi SET so_luong=?, tinh_trang=?, ghi_chu=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, r.getSoLuong());
            ps.setString(2, r.getTinhTrang());
            ps.setString(3, r.getGhiChu());
            ps.setInt(4, r.getId());
            ps.executeUpdate();
        }
    }

    // Gỡ thiết bị khỏi phòng (chỉ xóa dòng gán, thiết bị vẫn còn trong danh mục)
    public void xoa(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM phong_thiet_bi WHERE id = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}