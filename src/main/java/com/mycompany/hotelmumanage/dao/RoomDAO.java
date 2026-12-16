package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.sql.Types;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    private static final String SELECT_JOIN =
        "SELECT p.*, l.ten_loai, l.don_gia FROM phong p JOIN loai_phong l ON p.loai_phong_id = l.id ";

    private Room doc(ResultSet rs) throws SQLException {
        Room r = new Room();
        r.setId(rs.getInt("id"));
        r.setSoPhong(rs.getString("so_phong"));
        int tang = rs.getInt("tang");
        r.setTang(rs.wasNull() ? null : tang);
        r.setTrangThai(rs.getString("trang_thai"));
        r.setLoaiPhongId(rs.getInt("loai_phong_id"));
        r.setTenLoai(rs.getString("ten_loai"));
        r.setDonGia(rs.getLong("don_gia"));
        return r;
    }

    public List<Room> layTatCa() throws SQLException {
        List<Room> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "ORDER BY p.so_phong");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ds.add(doc(rs));
            }
        }
        return ds;
    }

    private String dieuKien(String tuKhoa, String trangThai, int loaiId, List<Object> thamSo) {
        StringBuilder sb = new StringBuilder(" WHERE 1=1");
        if (tuKhoa != null && !tuKhoa.isEmpty()) {
            sb.append(" AND p.so_phong LIKE ?");
            thamSo.add("%" + tuKhoa + "%");
        }
        if (trangThai != null && !trangThai.isEmpty()) {
            sb.append(" AND p.trang_thai = ?");
            thamSo.add(trangThai);
        }
        if (loaiId > 0) {
            sb.append(" AND p.loai_phong_id = ?");
            thamSo.add(loaiId);
        }
        return sb.toString();
    }

    public List<Room> timKiem(String tuKhoa, String trangThai, int loaiId, int trang, int soDong)
            throws SQLException {
        List<Object> thamSo = new ArrayList<>();
        String sql = SELECT_JOIN + dieuKien(tuKhoa, trangThai, loaiId, thamSo)
                + " ORDER BY p.so_phong LIMIT ? OFFSET ?";
        thamSo.add(soDong);
        thamSo.add((trang - 1) * soDong);

        List<Room> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            for (int i = 0; i < thamSo.size(); i++) {
                ps.setObject(i + 1, thamSo.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ds.add(doc(rs));
                }
            }
        }
        return ds;
    }

    public int dem(String tuKhoa, String trangThai, int loaiId) throws SQLException {
        List<Object> thamSo = new ArrayList<>();
        String sql = "SELECT COUNT(*) FROM phong p" + dieuKien(tuKhoa, trangThai, loaiId, thamSo);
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

    public Room layTheoId(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(SELECT_JOIN + "WHERE p.id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? doc(rs) : null;
            }
        }
    }

    // idBoQua: khi sửa, bỏ qua chính phòng đang sửa (thêm mới thì truyền 0)
    public boolean tonTaiSoPhong(String soPhong, int idBoQua) throws SQLException {
        String sql = "SELECT 1 FROM phong WHERE so_phong = ? AND id <> ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, soPhong);
            ps.setInt(2, idBoQua);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public boolean coDonHoatDong(int phongId) throws SQLException {
        String sql = "SELECT 1 FROM dat_phong WHERE phong_id = ? "
                + "AND trang_thai IN ('CHO_XAC_NHAN','DA_XAC_NHAN','DA_NHAN_PHONG') "
                + "AND (trang_thai = 'DA_NHAN_PHONG' OR ngay_di > NOW()) LIMIT 1";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, phongId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public void them(Room r) throws SQLException {
        String sql = "INSERT INTO phong (so_phong, tang, loai_phong_id) VALUES (?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            dienThamSo(ps, r);
            ps.executeUpdate();
        }
    }

    public void sua(Room r) throws SQLException {
        String sql = "UPDATE phong SET so_phong=?, tang=?, loai_phong_id=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            dienThamSo(ps, r);
            ps.setInt(4, r.getId());
            ps.executeUpdate();
        }
    }

    public String doiTrangThaiThuCong(int id, String moi) throws SQLException {
        if (!"TRONG".equals(moi) && !"BAO_TRI".equals(moi)) {
            return "Trạng thái không hợp lệ";
        }
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                String hienTai;
                try (PreparedStatement ps = c.prepareStatement(
                        "SELECT trang_thai FROM phong WHERE id = ? FOR UPDATE")) {
                    ps.setInt(1, id);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            c.rollback();
                            return "Phòng không tồn tại";
                        }
                        hienTai = rs.getString("trang_thai");
                    }
                }

                boolean hopLe = ("TRONG".equals(moi)
                        && ("DANG_DON_DEP".equals(hienTai) || "BAO_TRI".equals(hienTai)))
                        || ("BAO_TRI".equals(moi)
                        && ("TRONG".equals(hienTai) || "DANG_DON_DEP".equals(hienTai)));
                if (!hopLe) {
                    c.rollback();
                    return "Không thể chuyển trạng thái phòng theo cách này (phòng đang có khách hoặc đang chờ dọn chỉ đổi qua nhận/trả phòng)";
                }

                if ("BAO_TRI".equals(moi)) {
                    try (PreparedStatement ps = c.prepareStatement(
                            "SELECT COUNT(*) FROM dat_phong WHERE phong_id = ? "
                            + "AND trang_thai IN ('CHO_XAC_NHAN','DA_XAC_NHAN') AND ngay_di > NOW()")) {
                        ps.setInt(1, id);
                        try (ResultSet rs = ps.executeQuery()) {
                            rs.next();
                            int n = rs.getInt(1);
                            if (n > 0) {
                                c.rollback();
                                return "Phòng còn " + n + " đơn đặt chưa hoàn tất, hãy hủy hoặc xử lý các đơn đó trước khi chuyển sang bảo trì";
                            }
                        }
                    }
                }

                try (PreparedStatement ps = c.prepareStatement(
                        "UPDATE phong SET trang_thai = ? WHERE id = ?")) {
                    ps.setString(1, moi);
                    ps.setInt(2, id);
                    ps.executeUpdate();
                }

                c.commit();
                return null;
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

    public List<Room> layPhongCanDon() throws SQLException {
        List<Room> ds = new ArrayList<>();
        String sql = SELECT_JOIN + "WHERE p.trang_thai = 'DANG_DON_DEP' ORDER BY p.so_phong";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ds.add(doc(rs));
            }
        }
        return ds;
    }

    public boolean donXong(int id) throws SQLException {
        String sql = "UPDATE phong SET trang_thai = 'TRONG' WHERE id = ? AND trang_thai = 'DANG_DON_DEP'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    public void xoa(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("DELETE FROM phong WHERE id = ?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    private void dienThamSo(PreparedStatement ps, Room r) throws SQLException {
        ps.setString(1, r.getSoPhong());
        if (r.getTang() == null) {
            ps.setNull(2, Types.INTEGER);
        } else {
            ps.setInt(2, r.getTang());
        }
        ps.setInt(3, r.getLoaiPhongId());
    }

    // Tìm phòng còn trống trong khoảng [den, di) cho cả hình thức QUA_DEM và THEO_GIO. loaiId = 0 nghĩa là mọi loại.
    public List<Room> timPhongTrong(LocalDateTime den, LocalDateTime di, int loaiId) throws SQLException {
        String sql = SELECT_JOIN
            + "WHERE p.trang_thai <> 'BAO_TRI' "
            + "AND (? = 0 OR p.loai_phong_id = ?) "
            + "AND NOT EXISTS ( "
            + "    SELECT 1 FROM dat_phong d "
            + "    WHERE d.phong_id = p.id "
            + "    AND d.trang_thai IN ('CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DA_NHAN_PHONG') "
            + "    AND d.ngay_den < ? AND d.ngay_di > ? ) "
            + "ORDER BY p.so_phong";

        List<Room> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, loaiId);
            ps.setInt(2, loaiId);
            ps.setTimestamp(3, Timestamp.valueOf(di));
            ps.setTimestamp(4, Timestamp.valueOf(den));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ds.add(doc(rs));
                }
            }
        }
        return ds;
    }

    // Tìm phòng họp (theo giờ) còn trống trong khoảng [den, di). loaiId = 0 nghĩa là mọi loại.
    public List<Room> timPhongHopTrong(LocalDateTime den, LocalDateTime di, int loaiId) throws SQLException {
        StringBuilder sql = new StringBuilder(SELECT_JOIN)
                .append("WHERE l.hinh_thuc = 'THEO_GIO' AND p.trang_thai <> 'BAO_TRI' ");
        if (loaiId > 0) {
            sql.append("AND p.loai_phong_id = ? ");
        }
        sql.append("AND NOT EXISTS ( ")
                .append("    SELECT 1 FROM dat_phong d ")
                .append("    WHERE d.phong_id = p.id ")
                .append("    AND d.trang_thai IN ('CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DA_NHAN_PHONG') ")
                .append("    AND d.ngay_den < ? AND d.ngay_di > ? ) ")
                .append("ORDER BY p.so_phong");

        List<Room> ds = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql.toString())) {
            int viTri = 1;
            if (loaiId > 0) {
                ps.setInt(viTri++, loaiId);
            }
            ps.setTimestamp(viTri++, Timestamp.valueOf(di));
            ps.setTimestamp(viTri, Timestamp.valueOf(den));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ds.add(doc(rs));
                }
            }
        }
        return ds;
    }
}