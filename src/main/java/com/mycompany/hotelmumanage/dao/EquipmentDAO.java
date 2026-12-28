package com.mycompany.hotelmumanage.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mycompany.hotelmumanage.model.Equipment;
import com.mycompany.hotelmumanage.util.DBConnection;

public class EquipmentDAO {

    private Equipment doc(ResultSet rs) throws SQLException {
        Equipment t = new Equipment();
        t.setId(rs.getInt("id"));
        t.setTenThietBi(rs.getString("ten_thiet_bi"));
        t.setLoai(rs.getString("loai"));
        t.setMoTa(rs.getString("mo_ta"));
        t.setDonGia(rs.getLong("don_gia"));
        return t;
    }

    public List<Equipment> layTatCa() throws SQLException {
        List<Equipment> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM thiet_bi ORDER BY loai, id");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) ds.add(doc(rs));
        }
        return ds;
    }

    public Equipment layTheoId(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("SELECT * FROM thiet_bi WHERE id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? doc(rs) : null;
            }
        }
    }

    public void them(Equipment t) throws SQLException {
        String sql = "INSERT INTO thiet_bi (ten_thiet_bi, loai, mo_ta, don_gia) VALUES (?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, t.getTenThietBi());
            ps.setString(2, t.getLoai());   // null thì MySQL lưu NULL
            ps.setString(3, t.getMoTa());
            ps.setLong(4, t.getDonGia());
            ps.executeUpdate();
        }
    }

    public void sua(Equipment t) throws SQLException {
        String sql = "UPDATE thiet_bi SET ten_thiet_bi=?, loai=?, mo_ta=?, don_gia=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, t.getTenThietBi());
            ps.setString(2, t.getLoai());
            ps.setString(3, t.getMoTa());
            ps.setLong(4, t.getDonGia());
            ps.setInt(5, t.getId());
            ps.executeUpdate();
        }
    }

    // Thiết bị đang gán cho phòng: khóa ngoại chặn lại, ném SQLIntegrityConstraintViolationException
    public void xoa(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM thiet_bi WHERE id = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}