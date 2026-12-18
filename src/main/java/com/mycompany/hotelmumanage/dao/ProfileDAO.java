package com.mycompany.hotelmumanage.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import com.mycompany.hotelmumanage.model.Profile;
import com.mycompany.hotelmumanage.util.DBConnection;

// Mọi hàm đều nhận taiKhoanId lấy từ session, KHÔNG BAO GIỜ lấy từ form.
public class ProfileDAO {

    private Profile doc(ResultSet rs) throws SQLException {
        Profile p = new Profile();
        p.setHoTen(rs.getString("ho_ten"));
        p.setSdt(rs.getString("sdt"));
        p.setEmail(rs.getString("email"));
        p.setDiaChi(rs.getString("dia_chi"));
        return p;
    }

    // Trả về null nếu tài khoản chưa có hồ sơ
    public Profile layHoSo(int taiKhoanId, boolean laKhach) throws SQLException {
        // Nhân viên không có email và dia_chi nên chọn NULL cho cùng một dạng cột
        String sql = laKhach
                ? "SELECT ho_ten, sdt, email, dia_chi FROM khach_hang WHERE tai_khoan_id = ?"
                : "SELECT ho_ten, sdt, NULL AS email, NULL AS dia_chi FROM nhan_vien WHERE tai_khoan_id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, taiKhoanId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? doc(rs) : null;
            }
        }
    }

    public void luuNhanVien(int taiKhoanId, Profile p) throws SQLException {
        String sql = "UPDATE nhan_vien SET ho_ten = ?, sdt = ? WHERE tai_khoan_id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getHoTen());
            ps.setString(2, p.getSdt());   // null thì MySQL lưu NULL
            ps.setInt(3, taiKhoanId);
            ps.executeUpdate();
        }
    }

    public void luuKhach(int taiKhoanId, Profile p) throws SQLException {
        String sql = "UPDATE khach_hang SET ho_ten = ?, sdt = ?, email = ?, dia_chi = ? WHERE tai_khoan_id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getHoTen());
            ps.setString(2, p.getSdt());
            ps.setString(3, p.getEmail());
            ps.setString(4, p.getDiaChi());
            ps.setInt(5, taiKhoanId);
            ps.executeUpdate();
        }
    }

    // true nếu SĐT này đang thuộc về một khách KHÁC (không tính chính mình)
    public boolean sdtThuocKhachKhac(String sdt, int taiKhoanId) throws SQLException {
        String sql = "SELECT 1 FROM khach_hang WHERE sdt = ? AND (tai_khoan_id IS NULL OR tai_khoan_id <> ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, sdt);
            ps.setInt(2, taiKhoanId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    // Kiểm tra mật khẩu cũ bằng BCrypt.checkpw. Hash không rời khỏi DAO.
    public boolean matKhauCuDung(int taiKhoanId, String matKhauCu) throws SQLException {
        String sql = "SELECT mat_khau FROM tai_khoan WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, taiKhoanId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return false;
                String hash = rs.getString("mat_khau");
                return hash != null && BCrypt.checkpw(matKhauCu, hash);
            }
        }
    }

    public void doiMatKhau(int taiKhoanId, String matKhauMoi) throws SQLException {
        String sql = "UPDATE tai_khoan SET mat_khau = ? WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, BCrypt.hashpw(matKhauMoi, BCrypt.gensalt()));
            ps.setInt(2, taiKhoanId);
            ps.executeUpdate();
        }
    }
}