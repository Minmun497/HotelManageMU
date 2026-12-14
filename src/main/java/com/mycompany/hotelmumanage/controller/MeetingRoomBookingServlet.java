package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.CustomerDAO;
import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.dao.RoomTypeDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.model.RoomType;
import com.mycompany.hotelmumanage.model.User;
import com.mycompany.hotelmumanage.util.GioHop;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet({"/quanly/phonghop", "/letan/phonghop"})
public class MeetingRoomBookingServlet extends HttpServlet {

    private final RoomDAO roomDao = new RoomDAO();
    private final RoomTypeDAO roomTypeDao = new RoomTypeDAO();
    private final CustomerDAO customerDao = new CustomerDAO();
    private final BookingDAO bookingDao = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        try {
            req.setAttribute("dsKhach", customerDao.layTatCa());

            String ngayRaw = req.getParameter("ngay");
            String batDauRaw = req.getParameter("batDau");
            String ketThucRaw = req.getParameter("ketThuc");

            String ngayNhap = (ngayRaw == null) ? "" : ngayRaw.trim();
            String batDauNhap = (batDauRaw == null) ? "" : batDauRaw.trim();
            String ketThucNhap = (ketThucRaw == null) ? "" : ketThucRaw.trim();
            req.setAttribute("ngayNhap", ngayNhap);
            req.setAttribute("batDauNhap", batDauNhap);
            req.setAttribute("ketThucNhap", ketThucNhap);

            if (ngayRaw != null && batDauRaw != null && ketThucRaw != null) {
                LocalDate ngay = null;
                LocalTime batDau = null;
                LocalTime ketThuc = null;
                String loi = null;
                try {
                    if (!ngayNhap.isEmpty()) {
                        ngay = LocalDate.parse(ngayNhap);
                    }
                    if (!batDauNhap.isEmpty()) {
                        batDau = LocalTime.parse(batDauNhap);
                    }
                    if (!ketThucNhap.isEmpty()) {
                        ketThuc = LocalTime.parse(ketThucNhap);
                    }
                } catch (DateTimeParseException e) {
                    loi = "Ngày hoặc giờ không hợp lệ";
                }
                if (loi == null) {
                    loi = GioHop.kiemTra(ngay, batDau, ketThuc);
                }
                if (loi != null) {
                    req.setAttribute("loi", loi);
                } else {
                    napDsPhongTrong(req, ngay, batDau, ketThuc);
                }
            }

            req.getRequestDispatcher("/WEB-INF/views/datphong/phonghop.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        HttpSession session = req.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            int khachHangId = soNguyen(req.getParameter("khachHangId"), 0);
            int phongId = soNguyen(req.getParameter("phongId"), 0);
            String ngayRaw = req.getParameter("ngay");
            String batDauRaw = req.getParameter("batDau");
            String ketThucRaw = req.getParameter("ketThuc");

            String ngayNhap = (ngayRaw == null) ? "" : ngayRaw.trim();
            String batDauNhap = (batDauRaw == null) ? "" : batDauRaw.trim();
            String ketThucNhap = (ketThucRaw == null) ? "" : ketThucRaw.trim();

            req.setAttribute("ngayNhap", ngayNhap);
            req.setAttribute("batDauNhap", batDauNhap);
            req.setAttribute("ketThucNhap", ketThucNhap);
            req.setAttribute("khachChon", khachHangId);

            LocalDate ngay = null;
            LocalTime batDau = null;
            LocalTime ketThuc = null;
            String loi = null;
            try {
                if (!ngayNhap.isEmpty()) {
                    ngay = LocalDate.parse(ngayNhap);
                }
                if (!batDauNhap.isEmpty()) {
                    batDau = LocalTime.parse(batDauNhap);
                }
                if (!ketThucNhap.isEmpty()) {
                    ketThuc = LocalTime.parse(ketThucNhap);
                }
            } catch (DateTimeParseException e) {
                loi = "Ngày hoặc giờ không hợp lệ";
            }

            if (loi == null) {
                loi = GioHop.kiemTra(ngay, batDau, ketThuc);
            }
            boolean gioHopLe = (loi == null);

            Room phong = (phongId > 0) ? roomDao.layTheoId(phongId) : null;
            RoomType loai = (phong != null) ? roomTypeDao.layTheoId(phong.getLoaiPhongId()) : null;
            if (loi == null) {
                if (phong == null || loai == null || !"THEO_GIO".equals(loai.getHinhThuc())
                        || "BAO_TRI".equals(phong.getTrangThai())) {
                    loi = "Phòng họp không hợp lệ";
                } else if (khachHangId <= 0 || customerDao.layTheoId(khachHangId) == null) {
                    loi = "Vui lòng chọn khách hàng";
                }
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
                req.setAttribute("dsKhach", customerDao.layTatCa());
                if (gioHopLe) {
                    napDsPhongTrong(req, ngay, batDau, ketThuc);
                }
                req.getRequestDispatcher("/WEB-INF/views/datphong/phonghop.jsp").forward(req, resp);
                return;
            }

            Booking booking = new Booking();
            booking.setKhachHangId(khachHangId);
            booking.setPhongId(phong.getId());
            booking.setNgayDen(LocalDateTime.of(ngay, batDau));
            booking.setNgayDi(LocalDateTime.of(ngay, ketThuc));
            booking.setTienCoc(0);
            booking.setNguon("LE_TAN");

            if (!bookingDao.taoDatPhong(booking, user.getId())) {
                req.setAttribute("loi", "Phòng đã có người đặt trong khung giờ này");
                req.setAttribute("dsKhach", customerDao.layTatCa());
                napDsPhongTrong(req, ngay, batDau, ketThuc);
                req.getRequestDispatcher("/WEB-INF/views/datphong/phonghop.jsp").forward(req, resp);
                return;
            }

            resp.sendRedirect(req.getContextPath() + req.getServletPath().replace("/phonghop", "/datphong"));
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void napDsPhongTrong(HttpServletRequest req, LocalDate ngay, LocalTime batDau, LocalTime ketThuc)
            throws SQLException {
        LocalDateTime den = LocalDateTime.of(ngay, batDau);
        LocalDateTime di = LocalDateTime.of(ngay, ketThuc);
        List<Room> dsPhongTrong = roomDao.timPhongHopTrong(den, di, 0);
        int soBlock = GioHop.soBlock(den, di);

        Map<Integer, RoomType> loaiTheoId = new HashMap<>();
        for (RoomType loai : roomTypeDao.layTatCa()) {
            loaiTheoId.put(loai.getId(), loai);
        }

        Map<Integer, Integer> dsSucChua = new HashMap<>();
        Map<Integer, Long> dsTienPhong = new HashMap<>();
        for (Room phong : dsPhongTrong) {
            RoomType loai = loaiTheoId.get(phong.getLoaiPhongId());
            long donGiaGio = (loai != null) ? loai.getDonGia() : phong.getDonGia();
            int sucChua = (loai != null) ? loai.getSucChua() : 0;
            dsSucChua.put(phong.getId(), sucChua);
            dsTienPhong.put(phong.getId(), GioHop.tienPhong(donGiaGio, soBlock));
        }

        req.setAttribute("dsPhongTrong", dsPhongTrong);
        req.setAttribute("soBlock", soBlock);
        req.setAttribute("dsSucChua", dsSucChua);
        req.setAttribute("dsTienPhong", dsTienPhong);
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
}
