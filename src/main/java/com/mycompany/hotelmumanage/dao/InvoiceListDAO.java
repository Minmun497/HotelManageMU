package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.InvoiceListItem;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

// Chỉ ĐỌC dữ liệu (chỉ có SELECT). Cố ý KHÔNG dùng InvoiceDAO.layDanhSach vì hàm đó còn tự tạo hóa đơn.
public class InvoiceListDAO {

    public static final int TOI_DA = 100;   // tối đa số dòng trả về

    private InvoiceListItem doc(ResultSet rs) throws SQLException {
        InvoiceListItem h = new InvoiceListItem();
        h.setId(rs.getInt("id"));
        h.setDatPhongId(rs.getInt("dat_phong_id"));
        h.setTenKhach(rs.getString("ho_ten"));
        h.setSdtKhach(rs.getString("sdt"));
        h.setSoPhong(rs.getString("so_phong"));
        h.setTrangThai(rs.getString("trang_thai"));
        long tt = rs.getLong("tong_tien");
        h.setTongTien(rs.wasNull() ? null : tt);
        h.setPhuongThuc(rs.getString("phuong_thuc"));
        h.setNgayTao(rs.getTimestamp("ngay_tao").toLocalDateTime());
        return h;
    }

    // trangThai: "" = tất cả. tuNgay và denNgay cùng null = không lọc theo ngày.
    // Mới nhất trước, tối đa TOI_DA dòng.
    public List<InvoiceListItem> layDanhSach(String trangThai, LocalDate tuNgay, LocalDate denNgay) throws SQLException {
        StringBuilder sql = new StringBuilder(
                "SELECT h.id, h.dat_phong_id, h.tong_tien, h.phuong_thuc, h.trang_thai, h.ngay_tao, "
                + "k.ho_ten, k.sdt, p.so_phong "
                + "FROM hoa_don h "
                + "JOIN dat_phong d ON h.dat_phong_id = d.id "
                + "JOIN khach_hang k ON d.khach_hang_id = k.id "
                + "JOIN phong p ON d.phong_id = p.id "
                + "WHERE 1=1 ");
        List<Object> thamSo = new ArrayList<>();
        if (trangThai != null && !trangThai.isEmpty()) {
            sql.append("AND h.trang_thai = ? ");
            thamSo.add(trangThai);
        }
        if (tuNgay != null && denNgay != null) {
            sql.append("AND h.ngay_tao >= ? AND h.ngay_tao < ? ");
            thamSo.add(Timestamp.valueOf(tuNgay.atStartOfDay()));
            thamSo.add(Timestamp.valueOf(denNgay.plusDays(1).atStartOfDay()));   // hết ngày đến, tính cả 23:59:59
        }
        sql.append("ORDER BY h.ngay_tao DESC, h.id DESC LIMIT ?");
        thamSo.add(TOI_DA);

        List<InvoiceListItem> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql.toString())) {
            for (int i = 0; i < thamSo.size(); i++) {
                ps.setObject(i + 1, thamSo.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) ds.add(doc(rs));
            }
        }
        return ds;
    }
}
