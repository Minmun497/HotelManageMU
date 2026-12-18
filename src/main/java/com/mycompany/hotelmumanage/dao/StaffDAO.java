package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Staff;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import org.mindrot.jbcrypt.BCrypt;

public class StaffDAO {

    // JOIN để lấy luôn tên đăng nhập, vai trò, trạng thái tài khoản
    private static final String SELECT_JOIN =
    "SELECT n.*, t.ten_dang_nhap, t.vai_tro, t.trang_thai "
    + "FROM nhan_vien n JOIN tai_khoan t ON n.tai_khoan_id = t.id ";

    private Staff doc(ResultSet rs) throws SQLException {
        Staff s = new Staff();
        s.setId(rs.getInt("id"));
        s.setHoTen(rs.getString("ho_ten"));
        s.setSdt(rs.getString("sdt"));
        s.setChucVu(rs.getString("chuc_vu"));
        s.setTaiKhoanId(rs.getInt("tai_khoan_id"));
        s.setTenDangNhap(rs.getString("ten_dang_nhap"));
        s.setVaiTro(rs.getString("vai_tro"));
        s.setTrangThai(rs.getString("trang_thai"));
        return s;
    }

    public List<Staff> layTatCa() throws SQLException {
        List<Staff> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "ORDER BY n.id");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) ds.add(doc(rs));
        }
        return ds;
    }

    public Staff layTheoId(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "WHERE n.id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? doc(rs) : null;
            }
        }
    }

    // Tạo tài khoản (vai trò cố định LE_TAN) + nhân viên trong MỘT transaction:
    // bước nào lỗi thì rollback, không để lại tài khoản mồ côi.
    public void them(Staff s, String matKhau) throws SQLException {
        String sqlTk = "INSERT INTO tai_khoan (ten_dang_nhap, mat_khau, vai_tro) VALUES (?, ?, 'LE_TAN')";
        String sqlNv = "INSERT INTO nhan_vien (ho_ten, sdt, chuc_vu, tai_khoan_id) VALUES (?,?,?,?)";
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                int taiKhoanId;
                try (PreparedStatement ps = c.prepareStatement(sqlTk, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1, s.getTenDangNhap());
                    ps.setString(2, BCrypt.hashpw(matKhau, BCrypt.gensalt()));
                    ps.executeUpdate();
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        rs.next();
                        taiKhoanId = rs.getInt(1);
                    }
                }
                try (PreparedStatement ps = c.prepareStatement(sqlNv)) {
                    ps.setString(1, s.getHoTen());
                    ps.setString(2, s.getSdt());       // null thì MySQL lưu NULL
                    ps.setString(3, s.getChucVu());
                    ps.setInt(4, taiKhoanId);
                    ps.executeUpdate();
                }
                c.commit();
            } catch (SQLException e) {
                c.rollback();
                throw e;
            } finally {
                try {
                    c.setAutoCommit(true);
                } catch (SQLException ignored) {
                }
            }
        }
    }

    // Chỉ sửa họ tên, SĐT, chức vụ. Không đụng tới tên đăng nhập.
    public void sua(Staff s) throws SQLException {
        String sql = "UPDATE nhan_vien SET ho_ten=?, sdt=?, chuc_vu=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, s.getHoTen());
            ps.setString(2, s.getSdt());
            ps.setString(3, s.getChucVu());
            ps.setInt(4, s.getId());
            ps.executeUpdate();
        }
    }

    // Đặt lại mật khẩu: chỉ cho tài khoản LE_TAN (điều kiện vai_tro nằm ngay trong SQL)
    public void datLaiMatKhau(int taiKhoanId, String matKhauMoi) throws SQLException {
        String sql = "UPDATE tai_khoan SET mat_khau = ? WHERE id = ? AND vai_tro = 'LE_TAN'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, BCrypt.hashpw(matKhauMoi, BCrypt.gensalt()));
            ps.setInt(2, taiKhoanId);
            ps.executeUpdate();
        }
    }

    // Khóa hoặc mở tài khoản. trangThai là HOAT_DONG hoặc KHOA (servlet đã kiểm tra)
    public void doiTrangThaiTaiKhoan(int taiKhoanId, String trangThai) throws SQLException {
        String sql = "UPDATE tai_khoan SET trang_thai = ? WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, trangThai);
            ps.setInt(2, taiKhoanId);
            ps.executeUpdate();
        }
    }
}