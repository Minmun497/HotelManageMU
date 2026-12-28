package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.util.CsrfUtil;
import com.mycompany.hotelmumanage.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

@WebServlet({"/quanly/checkin", "/letan/checkin"})
public class CheckInOutServlet extends HttpServlet {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    private final BookingDAO bookingDao = new BookingDAO();

    public static class DonInfo {
        private int id;
        private String hoTen;
        private String sdt;
        private String cccd;
        private String soPhong;
        private boolean phongSanSang;
        private String ngayDenHienThi;
        private String ngayDiHienThi;
        private long tienCoc;
        private long tienDichVu;
        private boolean quaHan;
        private boolean chuaDenNgay;
        private boolean denNgayNhan;
        private boolean denHanTra;
        private boolean quaHanTra;

        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        public String getHoTen() { return hoTen; }
        public void setHoTen(String hoTen) { this.hoTen = hoTen; }
        public String getSdt() { return sdt; }
        public void setSdt(String sdt) { this.sdt = sdt; }
        public String getCccd() { return cccd; }
        public void setCccd(String cccd) { this.cccd = cccd; }
        public String getSoPhong() { return soPhong; }
        public void setSoPhong(String soPhong) { this.soPhong = soPhong; }
        public boolean isPhongSanSang() { return phongSanSang; }
        public void setPhongSanSang(boolean phongSanSang) { this.phongSanSang = phongSanSang; }
        public String getNgayDenHienThi() { return ngayDenHienThi; }
        public void setNgayDenHienThi(String ngayDenHienThi) { this.ngayDenHienThi = ngayDenHienThi; }
        public String getNgayDiHienThi() { return ngayDiHienThi; }
        public void setNgayDiHienThi(String ngayDiHienThi) { this.ngayDiHienThi = ngayDiHienThi; }
        public long getTienCoc() { return tienCoc; }
        public void setTienCoc(long tienCoc) { this.tienCoc = tienCoc; }
        public long getTienDichVu() { return tienDichVu; }
        public void setTienDichVu(long tienDichVu) { this.tienDichVu = tienDichVu; }
        public boolean isQuaHan() { return quaHan; }
        public void setQuaHan(boolean quaHan) { this.quaHan = quaHan; }
        public boolean isChuaDenNgay() { return chuaDenNgay; }
        public void setChuaDenNgay(boolean chuaDenNgay) { this.chuaDenNgay = chuaDenNgay; }
        public boolean isDenNgayNhan() { return denNgayNhan; }
        public void setDenNgayNhan(boolean denNgayNhan) { this.denNgayNhan = denNgayNhan; }
        public boolean isDenHanTra() { return denHanTra; }
        public void setDenHanTra(boolean denHanTra) { this.denHanTra = denHanTra; }
        public boolean isQuaHanTra() { return quaHanTra; }
        public void setQuaHanTra(boolean quaHanTra) { this.quaHanTra = quaHanTra; }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String base = req.getContextPath() + req.getServletPath();
            String rolePrefix = "/letan";
            if (req.getServletPath().startsWith("/quanly")) {
                rolePrefix = "/quanly";
            }
            String prefix = req.getContextPath() + rolePrefix;

            String tuKhoa = req.getParameter("tuKhoa");
            String kw = "";
            if (tuKhoa != null) {
                kw = tuKhoa.trim();
            }

            List<DonInfo> dsCheckIn = layDanhSachCheckIn(kw);
            List<DonInfo> dsDangO = layDanhSachDangO(kw);

            int soTraHomNay = 0;
            for (DonInfo item : dsDangO) {
                if (item.isDenHanTra()) {
                    soTraHomNay++;
                }
            }

            req.setAttribute("base", base);
            req.setAttribute("prefix", prefix);
            req.setAttribute("tuKhoa", kw);
            req.setAttribute("dsCheckIn", dsCheckIn);
            req.setAttribute("dsDangO", dsDangO);
            req.setAttribute("soChoCheckIn", dsCheckIn.size());
            req.setAttribute("soDangO", dsDangO.size());
            req.setAttribute("soTraHomNay", soTraHomNay);
            req.setAttribute("soDaTraHomNay", demDaTraHomNay());

            req.getRequestDispatcher("/WEB-INF/views/datphong/checkin.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!CsrfUtil.hopLe(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF token khong hop le");
            return;
        }

        String base = req.getContextPath() + req.getServletPath();
        String rolePrefix = req.getServletPath().startsWith("/quanly") ? "/quanly" : "/letan";
        String prefix = req.getContextPath() + rolePrefix;

        String action = req.getParameter("action");
        int id = soNguyen(req.getParameter("id"), 0);

        if (id <= 0) {
            resp.sendRedirect(base);
            return;
        }

        try {
            if ("checkin".equals(action)) {
                String loi = bookingDao.nhanPhong(id);
                if (loi != null) {
                    req.getSession().setAttribute("flashLoi", loi);
                } else {
                    req.getSession().setAttribute("flashOk", "Check-in thành công cho đơn đặt phòng #" + id + "!");
                }
            } else if ("checkout".equals(action)) {
                String loi = bookingDao.traPhong(id);
                if (loi != null) {
                    req.getSession().setAttribute("flashLoi", loi);
                } else {
                    boolean kiemTraThietBi = "1".equals(req.getParameter("kiemTraThietBi"));
                    if (kiemTraThietBi) {
                        resp.sendRedirect(prefix + "/kiemke?datPhongId=" + id + "&fromCheckout=1");
                        return;
                    }
                    req.getSession().setAttribute("flashOk",
                            "Check-out thành công đơn #" + id + "! Phòng đã chuyển sang trạng thái Đang dọn dẹp.");
                    req.getSession().setAttribute("flashHoaDonDpId", id);
                }
            } else if ("huy".equals(action)) {
                if (bookingDao.doiTrangThai(id, "HUY", "DA_XAC_NHAN")) {
                    req.getSession().setAttribute("flashOk", "Đã hủy đơn đặt phòng #" + id + ".");
                } else {
                    req.getSession().setAttribute("flashLoi",
                            "Không hủy được: đơn không tồn tại hoặc không còn ở trạng thái Đã xác nhận.");
                }
            } else {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }
            resp.sendRedirect(base);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // Lấy toàn bộ đơn Đã xác nhận (nút Check-in chỉ hiện và chỉ được phép khi đúng khoảng ngày đặt)
    private List<DonInfo> layDanhSachCheckIn(String kw) throws SQLException {
        String sql = "SELECT d.id, d.ngay_den, d.ngay_di, d.tien_coc, "
                + "k.ho_ten, k.sdt, k.cccd, p.so_phong, p.trang_thai AS trang_thai_phong, lp.hinh_thuc "
                + "FROM dat_phong d "
                + "JOIN khach_hang k ON d.khach_hang_id = k.id "
                + "JOIN phong p ON d.phong_id = p.id "
                + "JOIN loai_phong lp ON p.loai_phong_id = lp.id "
                + "WHERE d.trang_thai = 'DA_XAC_NHAN' "
                + "AND (CAST(d.id AS CHAR) LIKE ? OR k.ho_ten LIKE ? OR k.sdt LIKE ? "
                + "OR COALESCE(k.cccd, '') LIKE ? OR p.so_phong LIKE ?) "
                + "ORDER BY d.ngay_den ASC, d.id ASC";

        List<DonInfo> list = new ArrayList<>();
        LocalDate homNay = LocalDate.now();
        String p = "%" + kw + "%";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p);
            ps.setString(2, p);
            ps.setString(3, p);
            ps.setString(4, p);
            ps.setString(5, p);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    DonInfo item = new DonInfo();
                    LocalDateTime ngayDen = rs.getTimestamp("ngay_den").toLocalDateTime();
                    LocalDateTime ngayDi = rs.getTimestamp("ngay_di").toLocalDateTime();
                    String ttPhong = rs.getString("trang_thai_phong");

                    item.setId(rs.getInt("id"));
                    item.setHoTen(rs.getString("ho_ten"));
                    item.setSdt(rs.getString("sdt"));
                    item.setCccd(rs.getString("cccd"));
                    item.setSoPhong(rs.getString("so_phong"));
                    item.setPhongSanSang("TRONG".equals(ttPhong));
                    item.setNgayDenHienThi(ngayDen.format(FMT));
                    item.setNgayDiHienThi(ngayDi.format(FMT));
                    item.setTienCoc(rs.getLong("tien_coc"));
                    LocalDate ngayDenD = ngayDen.toLocalDate();
                    Booking kiemTra = new Booking();
                    kiemTra.setNgayDen(ngayDen);
                    kiemTra.setNgayDi(ngayDi);
                    boolean hopLeNgay = "THEO_GIO".equals(rs.getString("hinh_thuc"))
                            ? homNay.equals(ngayDenD)
                            : kiemTra.isDenNgayNhan();
                    item.setDenNgayNhan(hopLeNgay);
                    item.setChuaDenNgay(homNay.isBefore(ngayDenD));
                    item.setQuaHan(ngayDenD.isBefore(homNay));
                    list.add(item);
                }
            }
        }
        return list;
    }

    private List<DonInfo> layDanhSachDangO(String kw) throws SQLException {
        String sql = "SELECT d.id, d.ngay_den, d.ngay_di, "
                + "k.ho_ten, k.sdt, p.so_phong, "
                + "COALESCE((SELECT SUM(s.so_luong * s.don_gia) FROM dich_vu_su_dung s "
                + "WHERE s.dat_phong_id = d.id), 0) AS tien_dv "
                + "FROM dat_phong d "
                + "JOIN khach_hang k ON d.khach_hang_id = k.id "
                + "JOIN phong p ON d.phong_id = p.id "
                + "WHERE d.trang_thai = 'DA_NHAN_PHONG' "
                + "AND (CAST(d.id AS CHAR) LIKE ? OR k.ho_ten LIKE ? OR k.sdt LIKE ? "
                + "OR COALESCE(k.cccd, '') LIKE ? OR p.so_phong LIKE ?) "
                + "ORDER BY (DATE(d.ngay_di) <= CURDATE()) DESC, d.ngay_di ASC, d.id ASC";

        List<DonInfo> list = new ArrayList<>();
        LocalDate homNay = LocalDate.now();
        LocalDateTime bayGio = LocalDateTime.now();
        String p = "%" + kw + "%";

        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p);
            ps.setString(2, p);
            ps.setString(3, p);
            ps.setString(4, p);
            ps.setString(5, p);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    DonInfo item = new DonInfo();
                    LocalDateTime ngayDen = rs.getTimestamp("ngay_den").toLocalDateTime();
                    LocalDateTime ngayDi = rs.getTimestamp("ngay_di").toLocalDateTime();
                    LocalDate ngayTra = ngayDi.toLocalDate();

                    item.setId(rs.getInt("id"));
                    item.setHoTen(rs.getString("ho_ten"));
                    item.setSdt(rs.getString("sdt"));
                    item.setSoPhong(rs.getString("so_phong"));
                    item.setNgayDenHienThi(ngayDen.format(FMT));
                    item.setNgayDiHienThi(ngayDi.format(FMT));
                    item.setTienDichVu(rs.getLong("tien_dv"));
                    item.setDenHanTra(!ngayTra.isAfter(homNay));
                    item.setQuaHanTra(ngayDi.isBefore(bayGio));
                    list.add(item);
                }
            }
        }
        return list;
    }

    private int demDaTraHomNay() throws SQLException {
        String sql = "SELECT COUNT(*) FROM dat_phong WHERE trang_thai = 'DA_TRA_PHONG' AND DATE(ngay_di) = CURDATE()";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
            return 0;
        }
    }

    private int soNguyen(String s, int macDinh) {
        if (s == null || s.trim().isEmpty()) {
            return macDinh;
        }
        try {
            return Integer.parseInt(s.trim());
        } catch (NumberFormatException e) {
            return macDinh;
        }
    }
}
