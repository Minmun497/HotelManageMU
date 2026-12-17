package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class TopServiceDAO {

    public List<Object[]> layBanChay(LocalDate tu, LocalDate den) throws SQLException {
        String sql = "SELECT d.ten_dich_vu, "
                + "SUM(dv.so_luong) AS tong_so_luong, "
                + "SUM(dv.so_luong * dv.don_gia) AS doanh_thu "
                + "FROM dich_vu_su_dung dv "
                + "JOIN dich_vu d ON dv.dich_vu_id = d.id "
                + "JOIN hoa_don h ON dv.dat_phong_id = h.dat_phong_id "
                + "WHERE h.trang_thai = 'DA_THANH_TOAN' "
                + "AND h.ngay_tao >= ? "
                + "AND h.ngay_tao < ? "
                + "GROUP BY d.id, d.ten_dich_vu "
                + "ORDER BY tong_so_luong DESC "
                + "LIMIT 10";

        List<Object[]> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setTimestamp(1, Timestamp.valueOf(tu.atStartOfDay()));
            ps.setTimestamp(2, Timestamp.valueOf(den.plusDays(1).atStartOfDay()));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ds.add(new Object[]{
                        rs.getString("ten_dich_vu"),
                        rs.getLong("tong_so_luong"),
                        rs.getLong("doanh_thu")
                    });
                }
            }
        }
        return ds;
    }
}
