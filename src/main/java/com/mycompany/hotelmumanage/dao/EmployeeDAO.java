package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Employee;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import org.mindrot.jbcrypt.BCrypt;

public class EmployeeDAO {

    private Employee doc(ResultSet rs) throws SQLException {
        Employee e = new Employee();
        e.setId(rs.getInt("id"));
        e.setHoTen(rs.getString("ho_ten"));
        e.setChucVu(rs.getString("chuc_vu"));
        int tkId = rs.getInt("tai_khoan_id");
        e.setTaiKhoanId(rs.wasNull() ? null : tkId);
        e.setTenDangNhap(rs.getString("ten_dang_nhap"));
        e.setVaiTro(rs.getString("vai_tro"));
        e.setTrangThai(rs.getString("trang_thai"));
        return e;
    }

    public List<Employee> layTatCa() throws SQLException {
        String sql = "SELECT nv.id, nv.ho_ten, nv.chuc_vu, nv.tai_khoan_id, "
                   + "tk.ten_dang_nhap, tk.vai_tro, tk.trang_thai "
                   + "FROM nhan_vien nv "
                   + "LEFT JOIN tai_khoan tk ON nv.tai_khoan_id = tk.id "
                   + "ORDER BY nv.id";
        List<Employee> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ds.add(doc(rs));
            }
        }
        return ds;
    }

    public Employee layTheoId(int id) throws SQLException {
        String sql = "SELECT nv.id, nv.ho_ten, nv.chuc_vu, nv.tai_khoan_id, "
                   + "tk.ten_dang_nhap, tk.vai_tro, tk.trang_thai "
                   + "FROM nhan_vien nv "
                   + "LEFT JOIN tai_khoan tk ON nv.tai_khoan_id = tk.id "
                   + "WHERE nv.id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? doc(rs) : null;
            }
        }
    }

    public void themNhanVienVaTaiKhoan(String hoTen, String chucVu, String vaiTro,
                                        String tenDangNhap, String matKhau) throws SQLException {
        String sqlTk = "INSERT INTO tai_khoan (ten_dang_nhap, mat_khau, vai_tro, trang_thai) VALUES (?, ?, ?, 'HOAT_DONG')";
        String sqlNv = "INSERT INTO nhan_vien (ho_ten, chuc_vu, tai_khoan_id) VALUES (?, ?, ?)";

        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                int taiKhoanId;
                try (PreparedStatement ps = c.prepareStatement(sqlTk, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1, tenDangNhap);
                    ps.setString(2, BCrypt.hashpw(matKhau, BCrypt.gensalt()));
                    ps.setString(3, vaiTro);
                    ps.executeUpdate();
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        rs.next();
                        taiKhoanId = rs.getInt(1);
                    }
                }
                try (PreparedStatement ps = c.prepareStatement(sqlNv)) {
                    ps.setString(1, hoTen);
                    ps.setString(2, chucVu);
                    ps.setInt(3, taiKhoanId);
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

    public void sua(int id, String hoTen, String chucVu, String vaiTro, String matKhauMoi) throws SQLException {
        Employee hienTai = layTheoId(id);
        if (hienTai == null) return;

        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                try (PreparedStatement ps = c.prepareStatement(
                        "UPDATE nhan_vien SET ho_ten = ?, chuc_vu = ? WHERE id = ?")) {
                    ps.setString(1, hoTen);
                    ps.setString(2, chucVu);
                    ps.setInt(3, id);
                    ps.executeUpdate();
                }

                if (hienTai.getTaiKhoanId() != null) {
                    if (matKhauMoi != null && !matKhauMoi.isEmpty()) {
                        try (PreparedStatement ps = c.prepareStatement(
                                "UPDATE tai_khoan SET vai_tro = ?, mat_khau = ? WHERE id = ?")) {
                            ps.setString(1, vaiTro);
                            ps.setString(2, BCrypt.hashpw(matKhauMoi, BCrypt.gensalt()));
                            ps.setInt(3, hienTai.getTaiKhoanId());
                            ps.executeUpdate();
                        }
                    } else {
                        try (PreparedStatement ps = c.prepareStatement(
                                "UPDATE tai_khoan SET vai_tro = ? WHERE id = ?")) {
                            ps.setString(1, vaiTro);
                            ps.setInt(2, hienTai.getTaiKhoanId());
                            ps.executeUpdate();
                        }
                    }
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

    public void doiTrangThaiTaiKhoan(int taiKhoanId, String trangThaiMoi) throws SQLException {
        String sql = "UPDATE tai_khoan SET trang_thai = ? WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, trangThaiMoi);
            ps.setInt(2, taiKhoanId);
            ps.executeUpdate();
        }
    }
}