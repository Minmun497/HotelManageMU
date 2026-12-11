package com.mycompany.hotelmumanage.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

import com.mycompany.hotelmumanage.model.Equipment;
import com.mycompany.hotelmumanage.util.DBConnection;

public class EquipmentDAO {

    // Các trạng thái hợp lệ (chặn chữ lạ như "hong", "broken"...)
    public static final Set<String> TRANG_THAI_HOP_LE =
            Set.of("TOT", "HONG", "DANG_SUA", "THANH_LY");

    // LEFT JOIN: thiết bị ở kho (phong_id = NULL) vẫn hiện ra
    private static final String SELECT_JOIN =
    "SELECT t.*, p.so_phong FROM thiet_bi t LEFT JOIN phong p ON t.phong_id = p.id ";

    private Equipment doc(ResultSet rs) throws SQLException {
        Equipment d = new Equipment();
        d.setId(rs.getInt("id"));
        d.setTen(rs.getString("ten"));
        d.setLoai(rs.getString("loai"));
        int phongId = rs.getInt("phong_id");
        d.setPhongId(rs.wasNull() ? null : phongId);
        d.setSoPhong(rs.getString("so_phong"));
        d.setTrangThai(rs.getString("trang_thai"));
        Date ngay = rs.getDate("ngay_mua");
        d.setNgayMua(ngay == null ? null : ngay.toLocalDate());
        d.setGhiChu(rs.getString("ghi_chu"));
        return d;
    }

    public List<Equipment> layTatCa() throws SQLException {
        List<Equipment> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "ORDER BY p.so_phong, t.ten");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) ds.add(doc(rs));
        }
        return ds;
    }

    // phongId = 0 nghĩa là mọi phòng; phongId = -1 nghĩa là chỉ thiết bị ở kho
    private String dieuKien(String tuKhoa, String trangThai, int phongId, List<Object> thamSo) {
        StringBuilder sb = new StringBuilder(" WHERE 1=1");
        if (tuKhoa != null && !tuKhoa.isEmpty()) {
            sb.append(" AND t.ten LIKE ?");
            thamSo.add("%" + tuKhoa + "%");
        }
        if (trangThai != null && !trangThai.isEmpty()) {
            sb.append(" AND t.trang_thai = ?");
            thamSo.add(trangThai);
        }
        if (phongId > 0) {
            sb.append(" AND t.phong_id = ?");
            thamSo.add(phongId);
        } else if (phongId == -1) {
            sb.append(" AND t.phong_id IS NULL");
        }
        return sb.toString();
    }

    public List<Equipment> timKiem(String tuKhoa, String trangThai, int phongId, int trang, int soDong)
            throws SQLException {
        List<Object> thamSo = new ArrayList<>();
        String sql = SELECT_JOIN + dieuKien(tuKhoa, trangThai, phongId, thamSo)
                + " ORDER BY p.so_phong, t.ten LIMIT ? OFFSET ?";
        thamSo.add(soDong);
        thamSo.add((trang - 1) * soDong);

        List<Equipment> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < thamSo.size(); i++) {
                ps.setObject(i + 1, thamSo.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) ds.add(doc(rs));
            }
        }
        return ds;
    }

    public int dem(String tuKhoa, String trangThai, int phongId) throws SQLException {
        List<Object> thamSo = new ArrayList<>();
        String sql = "SELECT COUNT(*) FROM thiet_bi t" + dieuKien(tuKhoa, trangThai, phongId, thamSo);
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < thamSo.size(); i++) {
                ps.setObject(i + 1, thamSo.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }

    public Equipment layTheoId(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "WHERE t.id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? doc(rs) : null;
            }
        }
    }

    public List<Equipment> layTheoPhong(int phongId) throws SQLException {
        List<Equipment> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "WHERE t.phong_id = ? ORDER BY t.ten")) {
            ps.setInt(1, phongId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) ds.add(doc(rs));
            }
        }
        return ds;
    }

    public void them(Equipment d) throws SQLException {
        String sql = "INSERT INTO thiet_bi (ten, loai, phong_id, trang_thai, ngay_mua, ghi_chu) "
                   + "VALUES (?,?,?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            dienThamSo(ps, d);
            ps.executeUpdate();
        }
    }

    public void sua(Equipment d) throws SQLException {
        String sql = "UPDATE thiet_bi SET ten=?, loai=?, phong_id=?, trang_thai=?, ngay_mua=?, ghi_chu=? "
                   + "WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            dienThamSo(ps, d);
            ps.setInt(7, d.getId());
            ps.executeUpdate();
        }
    }

    // Trả về null nếu thành công, hoặc câu báo lỗi (giống doiTrangThaiThuCong của RoomDAO)
    public String doiTrangThai(int id, String moi) throws SQLException {
        if (!TRANG_THAI_HOP_LE.contains(moi)) {
            return "Trạng thái không hợp lệ";
        }
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(
                     "UPDATE thiet_bi SET trang_thai = ? WHERE id = ?")) {
            ps.setString(1, moi);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0 ? null : "Thiết bị không tồn tại";
        }
    }

    public void xoa(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM thiet_bi WHERE id = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    private void dienThamSo(PreparedStatement ps, Equipment d) throws SQLException {
        ps.setString(1, d.getTen());
        ps.setString(2, d.getLoai());
        if (d.getPhongId() == null) ps.setNull(3, Types.INTEGER); else ps.setInt(3, d.getPhongId());
        ps.setString(4, d.getTrangThai());
        if (d.getNgayMua() == null) ps.setNull(5, Types.DATE); else ps.setDate(5, Date.valueOf(d.getNgayMua()));
        ps.setString(6, d.getGhiChu());
    }
}