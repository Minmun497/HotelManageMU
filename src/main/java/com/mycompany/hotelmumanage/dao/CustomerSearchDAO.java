package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Customer;
import com.mycompany.hotelmumanage.model.StayHistory;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

// Chỉ ĐỌC dữ liệu (chỉ có SELECT). Không sửa CustomerDAO.
public class CustomerSearchDAO {

    public static final int TOI_DA = 50;   // tối đa số khách trả về

    private Customer doc(ResultSet rs) throws SQLException {
        Customer k = new Customer();
        k.setId(rs.getInt("id"));
        k.setHoTen(rs.getString("ho_ten"));
        k.setCccd(rs.getString("cccd"));
        k.setSdt(rs.getString("sdt"));
        k.setEmail(rs.getString("email"));
        k.setDiaChi(rs.getString("dia_chi"));
        int tk = rs.getInt("tai_khoan_id");
        k.setTaiKhoanId(rs.wasNull() ? null : tk);
        return k;
    }

    // Tìm theo tên, SĐT hoặc CCCD. Ký tự % và _ do người nhập được coi là ký tự thường.
    public List<Customer> timKhach(String tuKhoa) throws SQLException {
        String sql = "SELECT * FROM khach_hang "
                + "WHERE ho_ten LIKE ? ESCAPE '!' OR sdt LIKE ? ESCAPE '!' OR cccd LIKE ? ESCAPE '!' "
                + "ORDER BY ho_ten, id LIMIT ?";
        String mau = "%" + thoatKyTu(tuKhoa) + "%";
        List<Customer> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, mau);
            ps.setString(2, mau);
            ps.setString(3, mau);
            ps.setInt(4, TOI_DA);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) ds.add(doc(rs));
            }
        }
        return ds;
    }

    // Đặt dấu ! trước %, _ và chính dấu ! để LIKE hiểu chúng là chữ thường (khai báo ESCAPE '!')
    private String thoatKyTu(String s) {
        return s.replace("!", "!!").replace("%", "!%").replace("_", "!_");
    }

    private StayHistory docLichSu(ResultSet rs) throws SQLException {
        StayHistory s = new StayHistory();
        s.setDatPhongId(rs.getInt("id"));
        s.setSoPhong(rs.getString("so_phong"));
        s.setNgayDen(rs.getTimestamp("ngay_den").toLocalDateTime());
        s.setNgayDi(rs.getTimestamp("ngay_di").toLocalDateTime());
        s.setTrangThai(rs.getString("trang_thai"));
        int hoaDonId = rs.getInt("hoa_don_id");
        s.setHoaDonId(rs.wasNull() ? null : hoaDonId);
        s.setTrangThaiHoaDon(rs.getString("trang_thai_hoa_don"));
        return s;
    }

    // Các đơn đặt phòng của một khách, mới nhất trước. LEFT JOIN: đơn chưa có hóa đơn vẫn hiện.
    public List<StayHistory> layLichSu(int khachId) throws SQLException {
        String sql = "SELECT d.id, d.ngay_den, d.ngay_di, d.trang_thai, p.so_phong, "
                + "h.id AS hoa_don_id, h.trang_thai AS trang_thai_hoa_don "
                + "FROM dat_phong d "
                + "JOIN phong p ON d.phong_id = p.id "
                + "LEFT JOIN hoa_don h ON h.dat_phong_id = d.id "
                + "WHERE d.khach_hang_id = ? "
                + "ORDER BY d.ngay_den DESC, d.id DESC";
        List<StayHistory> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, khachId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) ds.add(docLichSu(rs));
            }
        }
        return ds;
    }
}
