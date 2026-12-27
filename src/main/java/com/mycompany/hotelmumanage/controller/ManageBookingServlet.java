package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.CustomerDAO;
import com.mycompany.hotelmumanage.dao.ExtensionDAO;
import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.model.User;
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
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import java.time.temporal.ChronoUnit;
import java.util.List;

@WebServlet({"/quanly/datphong", "/letan/datphong"})
public class ManageBookingServlet extends HttpServlet {

    private static final List<String> TRANG_THAI =
            List.of("CHO_XAC_NHAN", "DA_XAC_NHAN", "DA_NHAN_PHONG", "DA_TRA_PHONG", "HUY");

    private final RoomDAO roomDao = new RoomDAO();
    private final CustomerDAO customerDao = new CustomerDAO();
    private final BookingDAO bookingDao = new BookingDAO();
    private final ExtensionDAO extensionDao = new ExtensionDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        try {
            if (req.getParameter("phongId") == null) {
                hienDanhSach(req, resp);
                return;
            }
            if (!chuanBi(req)) {
                resp.sendRedirect(diTimPhong(req));
                return;
            }
            hienForm(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        try {
            String action = req.getParameter("action");
            if ("giahan".equals(action)) {
                giaHan(req, resp);
                return;
            }
            if ("giahanchuyen".equals(action)) {
                giaHanChuyenPhong(req, resp);
                return;
            }
            if (action != null) {
                doiTrangThai(req, resp, action);
                return;
            }

            if (!chuanBi(req)) {
                resp.sendRedirect(diTimPhong(req));
                return;
            }
            Room phong = (Room) req.getAttribute("phong");
            long tamTinh = (Long) req.getAttribute("tamTinh");
            LocalDateTime thoiGianDen = (LocalDateTime) req.getAttribute("thoiGianDen");
            LocalDateTime thoiGianDi = (LocalDateTime) req.getAttribute("thoiGianDi");

            int khachId = soNguyen(req.getParameter("khachHangId"), 0);
            String cocStr = req.getParameter("tienCoc");
            cocStr = (cocStr == null) ? "" : cocStr.trim();
            long coc = 0;
            String loi = null;
            try {
                if (!cocStr.isEmpty()) coc = Long.parseLong(cocStr);
            } catch (NumberFormatException e) {
                loi = "Tiền cọc phải là số";
            }
            if (loi == null) {
                if (khachId <= 0 || customerDao.layTheoId(khachId) == null) {
                    loi = "Vui lòng chọn khách hàng";
                } else if (coc < 0 || coc > tamTinh) {
                    loi = "Tiền cọc phải từ 0 đến " + tamTinh;
                }
            }
            if (loi != null) {
                baoLoi(req, resp, loi, khachId, cocStr);
                return;
            }

            Booking b = new Booking();
            b.setKhachHangId(khachId);
            b.setPhongId(phong.getId());
            b.setNgayDen(thoiGianDen);
            b.setNgayDi(thoiGianDi);
            b.setTienCoc(coc);

            User user = (User) req.getSession().getAttribute("user");
            if (!bookingDao.taoDatPhong(b, user.getId())) {
                baoLoi(req, resp, "Phòng không còn trống trong khoảng thời gian này (có thể vừa có người đặt)", khachId, cocStr);
                return;
            }
            resp.sendRedirect(req.getContextPath() + req.getServletPath() + "?dat=ok");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void doiTrangThai(HttpServletRequest req, HttpServletResponse resp, String action)
            throws SQLException, ServletException, IOException {
        int id = soNguyen(req.getParameter("id"), 0);
        if ("nhanphong".equals(action) || "traphong".equals(action)) {
            String loi = "nhanphong".equals(action) ? bookingDao.nhanPhong(id) : bookingDao.traPhong(id);
            if (loi != null) {
                req.setAttribute("loi", loi);
                hienDanhSach(req, resp);
                return;
            }
            if ("traphong".equals(action)) {
                resp.sendRedirect(req.getContextPath()
                        + req.getServletPath().replace("datphong", "hoadon") + "?datPhongId=" + id);
            } else {
                resp.sendRedirect(req.getContextPath() + req.getServletPath());
            }
            return;
        }
        boolean ok = false;
        switch (action) {
            case "xacnhan" -> {
                User user = (User) req.getSession().getAttribute("user");
                if (user == null) {
                    resp.sendRedirect(req.getContextPath() + "/login");
                    return;
                }
                ok = bookingDao.xacNhanDon(id, user.getId());
            }
            case "tuchoi" -> ok = bookingDao.doiTrangThai(id, "HUY", "CHO_XAC_NHAN");
            case "huy" -> ok = bookingDao.doiTrangThai(id, "HUY", "CHO_XAC_NHAN", "DA_XAC_NHAN");
            default -> {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }
        }
        if (!ok) {
            req.setAttribute("loi", "Không thực hiện được: đặt phòng không còn ở trạng thái phù hợp");
            hienDanhSach(req, resp);
            return;
        }
        resp.sendRedirect(req.getContextPath() + req.getServletPath());
    }

    private void giaHan(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int id = soNguyen(req.getParameter("id"), 0);
        String ngayDiMoiStr = req.getParameter("ngayDiMoi");
        LocalDate ngayDiMoi = null;
        String loi = null;

        if (ngayDiMoiStr == null || ngayDiMoiStr.trim().isEmpty()) {
            loi = "Vui lòng chọn ngày đi mới";
        } else {
            try {
                ngayDiMoi = LocalDate.parse(ngayDiMoiStr.trim());
            } catch (DateTimeParseException e) {
                loi = "Ngày đi mới không đúng định dạng yyyy-MM-dd";
            }
        }

        if (loi == null) {
            loi = extensionDao.giaHan(id, ngayDiMoi, user.getId());
            if (ExtensionDAO.LOI_TRUNG_PHONG.equals(loi)) {
                Room phongDeXuat = extensionDao.timPhongTuongDuong(id, ngayDiMoi);
                if (phongDeXuat != null) {
                    req.setAttribute("phongDeXuat", phongDeXuat);
                    req.setAttribute("datPhongIdGiaHan", id);
                    req.setAttribute("ngayDiMoiGiaHan", ngayDiMoi.toString());
                    loi = "Phòng hiện tại đã có người đặt. Có thể chuyển khách sang phòng tương đương bên dưới.";
                } else {
                    loi = "Phòng đã có người đặt và không còn phòng tương đương, khách cần trả phòng.";
                }
            }
        }

        if (loi != null) {
            req.setAttribute("loi", loi);
            hienDanhSach(req, resp);
            return;
        }
        resp.sendRedirect(req.getContextPath() + req.getServletPath());
    }

    private void giaHanChuyenPhong(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int id = soNguyen(req.getParameter("id"), 0);
        int phongMoiId = soNguyen(req.getParameter("phongMoiId"), 0);
        String ngayDiMoiStr = req.getParameter("ngayDiMoi");
        LocalDate ngayDiMoi = null;
        String loi = null;

        if (ngayDiMoiStr == null || ngayDiMoiStr.trim().isEmpty()) {
            loi = "Vui lòng chọn ngày đi mới";
        } else {
            try {
                ngayDiMoi = LocalDate.parse(ngayDiMoiStr.trim());
            } catch (DateTimeParseException e) {
                loi = "Ngày đi mới không đúng định dạng yyyy-MM-dd";
            }
        }

        if (loi == null) {
            loi = extensionDao.giaHanChuyenPhong(id, ngayDiMoi, phongMoiId, user.getId());
        }

        if (loi != null) {
            req.setAttribute("loi", loi);
            hienDanhSach(req, resp);
            return;
        }
        resp.sendRedirect(req.getContextPath() + req.getServletPath());
    }

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        String trangThai = req.getParameter("trangThai");
        if (trangThai == null || !TRANG_THAI.contains(trangThai)) trangThai = "";
        req.setAttribute("dsDatPhong", bookingDao.timKiem(trangThai));
        req.setAttribute("trangThai", trangThai);
        req.setAttribute("timPhongUrl", diTimPhong(req));
        req.setAttribute("dichVuUrl", req.getContextPath() + req.getServletPath().replace("datphong", "goidichvu"));
        req.setAttribute("hoaDonUrl", req.getContextPath() + req.getServletPath().replace("datphong", "hoadon"));
        req.getRequestDispatcher("/WEB-INF/views/datphong/datphong.jsp").forward(req, resp);
    }

    private boolean chuanBi(HttpServletRequest req) throws SQLException {
        try {
            int phongId = Integer.parseInt(req.getParameter("phongId"));
            LocalDate den = LocalDate.parse(req.getParameter("ngayDen"));
            LocalDate di = LocalDate.parse(req.getParameter("ngayDi"));
            Room phong = roomDao.layTheoId(phongId);
            if (phong == null || den.isBefore(LocalDate.now())) {
                return false;
            }

            String hinhThuc = "QUA_DEM";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(
                         "SELECT l.hinh_thuc FROM phong p JOIN loai_phong l ON p.loai_phong_id = l.id WHERE p.id = ?")) {
                ps.setInt(1, phongId);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        hinhThuc = rs.getString("hinh_thuc");
                    }
                }
            }
            boolean laTheoGio = "THEO_GIO".equals(hinhThuc);

            String gioDenStr = req.getParameter("gioDen");
            String gioDiStr = req.getParameter("gioDi");
            if (gioDenStr == null || gioDenStr.trim().isEmpty()) {
                gioDenStr = laTheoGio ? "08:00" : "14:00";
            }
            if (gioDiStr == null || gioDiStr.trim().isEmpty()) {
                gioDiStr = laTheoGio ? "18:00" : "12:00";
            }

            LocalTime gioNhan = LocalTime.parse(gioDenStr.trim());
            LocalTime gioTra = LocalTime.parse(gioDiStr.trim());
            LocalDateTime thoiGianDen = LocalDateTime.of(den, gioNhan);
            LocalDateTime thoiGianDi = LocalDateTime.of(di, gioTra);

            if (!thoiGianDi.isAfter(thoiGianDen)) {
                return false;
            }
            if (!laTheoGio && !di.isAfter(den)) {
                return false;
            }

            long soDonVi;
            if (laTheoGio) {
                long phut = Duration.between(thoiGianDen, thoiGianDi).toMinutes();
                soDonVi = (long) Math.ceil(phut / 60.0);
                if (soDonVi < 1) {
                    soDonVi = 1;
                }
            } else {
                soDonVi = ChronoUnit.DAYS.between(den, di);
            }

            req.setAttribute("phong", phong);
            req.setAttribute("ngayDen", den.toString());
            req.setAttribute("ngayDi", di.toString());
            req.setAttribute("gioDen", gioNhan.toString());
            req.setAttribute("gioDi", gioTra.toString());
            req.setAttribute("hinhThuc", hinhThuc);
            req.setAttribute("thoiGianDen", thoiGianDen);
            req.setAttribute("thoiGianDi", thoiGianDi);
            req.setAttribute("soDem", soDonVi);
            req.setAttribute("tamTinh", soDonVi * phong.getDonGia());
            req.setAttribute("dsKhach", customerDao.layTatCa());
            return true;
        } catch (NumberFormatException | DateTimeParseException | NullPointerException e) {
            return false;
        }
    }

    private void baoLoi(HttpServletRequest req, HttpServletResponse resp, String loi, int khachId, String cocStr)
            throws ServletException, IOException {
        req.setAttribute("loi", loi);
        req.setAttribute("khachChon", khachId);
        req.setAttribute("tienCocNhap", cocStr);
        hienForm(req, resp);
    }

    private String diTimPhong(HttpServletRequest req) {
        return req.getContextPath() + req.getServletPath().replace("datphong", "phongtrong");
    }

    private int soNguyen(String s, int macDinh) {
        if (s == null) return macDinh;
        s = s.trim();
        if (s.isEmpty()) return macDinh;
        try {
            return Integer.parseInt(s);
        } catch (NumberFormatException e) {
            return macDinh;
        }
    }

    private void hienForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/datphong/datphong-form.jsp").forward(req, resp);
    }
}
