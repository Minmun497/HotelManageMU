package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.FloorRoom;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

// Chỉ ĐỌC dữ liệu (chỉ có SELECT). Không sửa RoomDAO.
public class FloorPlanDAO {

    private FloorRoom doc(ResultSet rs) throws SQLException {
        FloorRoom p = new FloorRoom();
        p.setId(rs.getInt("id"));
        p.setSoPhong(rs.getString("so_phong"));
        int tang = rs.getInt("tang");
        p.setTang(rs.wasNull() ? null : tang);
        p.setTrangThai(rs.getString("trang_thai"));
        p.setTenLoai(rs.getString("ten_loai"));
        p.setHinhThuc(rs.getString("hinh_thuc"));
        return p;
    }

    // Tất cả phòng kèm tên loại và hình thức (qua đêm / theo giờ)
    public List<FloorRoom> layTatCa() throws SQLException {
        String sql = "SELECT p.id, p.so_phong, p.tang, p.trang_thai, lp.ten_loai, lp.hinh_thuc "
                + "FROM phong p JOIN loai_phong lp ON p.loai_phong_id = lp.id ORDER BY p.so_phong";
        List<FloorRoom> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) ds.add(doc(rs));
        }
        return ds;
    }
}
