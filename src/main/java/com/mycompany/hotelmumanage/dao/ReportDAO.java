package com.mycompany.hotelmumanage.dao;

import com.mycompany.hotelmumanage.model.GuestStats;
import com.mycompany.hotelmumanage.model.Occupancy;
import com.mycompany.hotelmumanage.model.RevenueRow;
import com.mycompany.hotelmumanage.model.RoomCount;
import com.mycompany.hotelmumanage.model.RoomStay;
import com.mycompany.hotelmumanage.util.DBConnection;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;

/*
 * ReportDAO: CHỈ ĐỌC dữ liệu. Trong file này chỉ có SELECT, không có INSERT / UPDATE / DELETE.
 *
 * ĐỊNH NGHĨA ĐÃ DÙNG
 * 1. Doanh thu một hóa đơn = tiền phòng + tiền dịch vụ - giảm giá. KHÔNG trừ tiền cọc.
 *    - Chỉ tính hóa đơn DA_THANH_TOAN, tính theo ngày hoa_don.ngay_tao.
 *    - Không dùng hoa_don.tong_tien.
 *    - Tiền phòng: gọi InvoiceDAO.layDoanO rồi cộng RoomStay.getThanhTien() (giống màn hình hóa đơn,
 *      đúng cả phòng họp tính theo block).
 *    - Tiền dịch vụ: SUM(so_luong * don_gia) trong dich_vu_su_dung. don_gia là giá lưu lúc dùng,
 *      KHÔNG lấy giá hiện tại ở bảng dich_vu. Lấy mọi dòng của đơn, giống ServiceUsageDAO.layTheoDatPhong.
 * 2. Check-in / check-out hôm nay: đơn có ngày đến / ngày đi là hôm nay (theo ngay_den, ngay_di)
 *    và trạng thái DA_NHAN_PHONG hoặc DA_TRA_PHONG.
 * 3. Lượng khách: số đơn có ngày đến nằm trong khoảng và trạng thái DA_NHAN_PHONG hoặc DA_TRA_PHONG;
 *    số khách khác nhau = số khach_hang_id khác nhau trong các đơn đó.
 * 4. Hiệu suất phòng = số đêm có khách / (số phòng QUA_DEM x số ngày của khoảng, tính cả hai đầu).
 *    Số đêm có khách đếm từ lich_su_phong của phòng QUA_DEM, đơn DA_NHAN_PHONG hoặc DA_TRA_PHONG:
 *    mỗi đoạn ở tính từ ngày tu_ngay đến NGÀY den_ngay (không tính đêm của ngày den_ngay), tối thiểu 1 đêm
 *    (giống cách InvoiceDAO.layDoanO tính số đêm). Đoạn chưa kết thúc (den_ngay NULL) tính đến hết đêm hôm nay.
 */
public class ReportDAO {

    private final InvoiceDAO invoiceDao = new InvoiceDAO();   // chỉ GỌI layDoanO (SELECT), không sửa InvoiceDAO

    // ===================== DASHBOARD =====================

    // Số phòng theo trạng thái. hinhThuc: "QUA_DEM" (phòng ở) hoặc "THEO_GIO" (phòng họp)
    public RoomCount demPhong(String hinhThuc) throws SQLException {
        String sql = "SELECT p.trang_thai, COUNT(*) AS so FROM phong p "
                + "JOIN loai_phong lp ON p.loai_phong_id = lp.id "
                + "WHERE lp.hinh_thuc = ? GROUP BY p.trang_thai";
        RoomCount d = new RoomCount();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, hinhThuc);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String trangThai = rs.getString("trang_thai");
                    int so = rs.getInt("so");
                    if ("TRONG".equals(trangThai)) d.setTrong(so);
                    else if ("DANG_O".equals(trangThai)) d.setDangO(so);
                    else if ("DANG_DON_DEP".equals(trangThai)) d.setDangDonDep(so);
                    else if ("BAO_TRI".equals(trangThai)) d.setBaoTri(so);
                }
            }
        }
        return d;
    }

    // Số đơn có ngày đến là ngày này
    public int demCheckIn(LocalDate ngay) throws SQLException {
        return demDonTheoCot("ngay_den", ngay);
    }

    // Số đơn có ngày đi là ngày này
    public int demCheckOut(LocalDate ngay) throws SQLException {
        return demDonTheoCot("ngay_di", ngay);
    }

    // tenCot chỉ nhận hai giá trị cố định do code truyền vào (không bao giờ từ người dùng)
    private int demDonTheoCot(String tenCot, LocalDate ngay) throws SQLException {
        String sql = "SELECT COUNT(*) FROM dat_phong WHERE DATE(" + tenCot + ") = ? "
                + "AND trang_thai IN ('DA_NHAN_PHONG','DA_TRA_PHONG')";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setDate(1, Date.valueOf(ngay));
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }

    // ===================== DOANH THU =====================

    // Từng hóa đơn ĐÃ THANH TOÁN có ngay_tao trong [tuNgay, denNgay] (tính cả hai ngày)
    public List<RevenueRow> layDoanhThuTungHoaDon(LocalDate tuNgay, LocalDate denNgay) throws SQLException {
        String sql = "SELECT dat_phong_id, giam_gia, ngay_tao FROM hoa_don "
                + "WHERE trang_thai = 'DA_THANH_TOAN' AND ngay_tao >= ? AND ngay_tao < ? "
                + "ORDER BY ngay_tao, id";
        List<RevenueRow> ds = new ArrayList<>();
        List<Integer> datPhongIds = new ArrayList<>();

        // Bước 1: đọc xong danh sách hóa đơn rồi mới tính tiền (không giữ kết nối mở khi gọi hàm khác)
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setTimestamp(1, Timestamp.valueOf(tuNgay.atStartOfDay()));
            ps.setTimestamp(2, Timestamp.valueOf(denNgay.plusDays(1).atStartOfDay()));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ds.add(doc(rs));
                    datPhongIds.add(rs.getInt("dat_phong_id"));
                }
            }
        }

        // Bước 2: tính tiền phòng và tiền dịch vụ cho từng hóa đơn
        for (int i = 0; i < ds.size(); i++) {
            int datPhongId = datPhongIds.get(i);
            ds.get(i).setTienPhong(tinhTienPhong(datPhongId));
            ds.get(i).setTienDichVu(tinhTienDichVu(datPhongId));
        }
        return ds;
    }

    private RevenueRow doc(ResultSet rs) throws SQLException {
        RevenueRow r = new RevenueRow();
        r.setNgay(rs.getTimestamp("ngay_tao").toLocalDateTime().toLocalDate());
        r.setGiamGia(rs.getLong("giam_gia"));
        r.setSoHoaDon(1);
        return r;
    }

    private long tinhTienPhong(int datPhongId) throws SQLException {
        long tong = 0;
        for (RoomStay doan : invoiceDao.layDoanO(datPhongId)) {
            tong += doan.getThanhTien();
        }
        return tong;
    }

    private long tinhTienDichVu(int datPhongId) throws SQLException {
        String sql = "SELECT COALESCE(SUM(so_luong * don_gia), 0) FROM dich_vu_su_dung WHERE dat_phong_id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, datPhongId);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getLong(1);
            }
        }
    }

    // ===================== LƯỢNG KHÁCH =====================

    public GuestStats thongKeKhach(LocalDate tuNgay, LocalDate denNgay) throws SQLException {
        String sql = "SELECT COUNT(*) AS so_don, COUNT(DISTINCT khach_hang_id) AS so_khach FROM dat_phong "
                + "WHERE trang_thai IN ('DA_NHAN_PHONG','DA_TRA_PHONG') AND ngay_den >= ? AND ngay_den < ?";
        GuestStats g = new GuestStats();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setTimestamp(1, Timestamp.valueOf(tuNgay.atStartOfDay()));
            ps.setTimestamp(2, Timestamp.valueOf(denNgay.plusDays(1).atStartOfDay()));
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                g.setSoDon(rs.getInt("so_don"));
                g.setSoKhach(rs.getInt("so_khach"));
            }
        }
        return g;
    }

    // ===================== HIỆU SUẤT PHÒNG =====================

    // homNay được truyền vào (không tự lấy giờ hệ thống) để dễ kiểm tra
    public Occupancy hieuSuatPhong(LocalDate tuNgay, LocalDate denNgay, LocalDate homNay) throws SQLException {
        Occupancy o = new Occupancy();
        o.setSoPhong(demPhongQuaDem());
        o.setSoNgay(ChronoUnit.DAYS.between(tuNgay, denNgay) + 1);

        // Lấy các đoạn ở có thể chạm khoảng lọc, rồi cắt cho khớp khoảng bằng Java
        String sql = "SELECT l.tu_ngay, l.den_ngay FROM lich_su_phong l "
                + "JOIN dat_phong d ON l.dat_phong_id = d.id "
                + "JOIN phong p ON l.phong_id = p.id "
                + "JOIN loai_phong lp ON p.loai_phong_id = lp.id "
                + "WHERE lp.hinh_thuc = 'QUA_DEM' AND d.trang_thai IN ('DA_NHAN_PHONG','DA_TRA_PHONG') "
                + "AND l.tu_ngay < ? AND (l.den_ngay IS NULL OR l.den_ngay >= ?)";
        LocalDate khoangBatDau = tuNgay;
        LocalDate khoangKetThuc = denNgay.plusDays(1);   // đầu ngày kế tiếp (không tính)
        long tongDem = 0;
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setTimestamp(1, Timestamp.valueOf(khoangKetThuc.atStartOfDay()));
            ps.setTimestamp(2, Timestamp.valueOf(tuNgay.atStartOfDay()));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LocalDate batDau = rs.getTimestamp("tu_ngay").toLocalDateTime().toLocalDate();
                    Timestamp den = rs.getTimestamp("den_ngay");
                    LocalDate ketThuc;   // đầu ngày không còn tính đêm
                    if (den == null) {
                        ketThuc = homNay.plusDays(1);    // đang ở: tính đến hết đêm hôm nay
                    } else {
                        LocalDate ngayDen = den.toLocalDateTime().toLocalDate();
                        LocalDate toiThieu = batDau.plusDays(1);   // tối thiểu 1 đêm
                        ketThuc = ngayDen.isAfter(toiThieu) ? ngayDen : toiThieu;
                    }
                    // Chỉ lấy phần đêm nằm trong khoảng lọc
                    LocalDate tu = batDau.isAfter(khoangBatDau) ? batDau : khoangBatDau;
                    LocalDate den2 = ketThuc.isBefore(khoangKetThuc) ? ketThuc : khoangKetThuc;
                    if (den2.isAfter(tu)) {
                        tongDem += ChronoUnit.DAYS.between(tu, den2);
                    }
                }
            }
        }
        o.setSoDemCoKhach(tongDem);
        return o;
    }

    private int demPhongQuaDem() throws SQLException {
        String sql = "SELECT COUNT(*) FROM phong p JOIN loai_phong lp ON p.loai_phong_id = lp.id "
                + "WHERE lp.hinh_thuc = 'QUA_DEM'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            rs.next();
            return rs.getInt(1);
        }
    }
}
