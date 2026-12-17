package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.dao.RoomEquipmentDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.model.RoomEquipment;
import com.mycompany.hotelmumanage.util.CsrfUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.Collections;
import java.util.List;

@WebServlet({"/quanly/kiemke", "/letan/kiemke"})
public class RoomInspectionServlet extends HttpServlet {

    private static final List<String> TINH_TRANG = List.of("TOT", "HONG", "DANG_SUA");

    private final BookingDAO bookingDao = new BookingDAO();
    private final RoomDAO roomDao = new RoomDAO();
    private final RoomEquipmentDAO roomEquipmentDao = new RoomEquipmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String base = req.getContextPath() + req.getServletPath();
        req.setAttribute("base", base);

        int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
        try {
            Booking booking = (datPhongId > 0) ? bookingDao.layTheoId(datPhongId) : null;
            if (booking == null || !"DA_TRA_PHONG".equals(booking.getTrangThai())) {
                req.setAttribute("loi", "Chỉ kiểm kê được đơn đã trả phòng");
                req.setAttribute("dsThietBiPhong", Collections.emptyList());
                req.getRequestDispatcher("/WEB-INF/views/quanly/kiemke.jsp").forward(req, resp);
                return;
            }

            hienTrang(req, resp, booking);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!CsrfUtil.hopLe(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String base = req.getContextPath() + req.getServletPath();
        req.setAttribute("base", base);

        int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
        int id = soNguyen(req.getParameter("id"), 0);
        String tinhTrangRaw = req.getParameter("tinhTrang");
        String ghiChuRaw = req.getParameter("ghiChu");
        String tinhTrang = (tinhTrangRaw == null) ? "" : tinhTrangRaw.trim();
        String ghiChu = (ghiChuRaw == null) ? "" : ghiChuRaw.trim();

        try {
            Booking booking = (datPhongId > 0) ? bookingDao.layTheoId(datPhongId) : null;
            if (booking == null || !"DA_TRA_PHONG".equals(booking.getTrangThai())) {
                req.setAttribute("loi", "Chỉ kiểm kê được đơn đã trả phòng");
                req.setAttribute("dsThietBiPhong", Collections.emptyList());
                req.getRequestDispatcher("/WEB-INF/views/quanly/kiemke.jsp").forward(req, resp);
                return;
            }

            RoomEquipment thietBi = (id > 0) ? roomEquipmentDao.layTheoId(id) : null;
            if (thietBi == null || thietBi.getPhongId() != booking.getPhongId()) {
                req.setAttribute("loi", "Thiết bị trong phòng không tồn tại");
                hienTrang(req, resp, booking);
                return;
            }

            String loi = null;
            if (!TINH_TRANG.contains(tinhTrang)) {
                loi = "Tình trạng không hợp lệ";
            } else if (ghiChu.length() > 255) {
                loi = "Ghi chú tối đa 255 ký tự";
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
                req.setAttribute("loiId", id);
                req.setAttribute("tinhTrangNhap", tinhTrang);
                req.setAttribute("ghiChuNhap", ghiChuRaw);
                hienTrang(req, resp, booking);
                return;
            }

            thietBi.setTinhTrang(tinhTrang);
            thietBi.setGhiChu(ghiChu.isEmpty() ? null : ghiChu);
            roomEquipmentDao.sua(thietBi);

            resp.sendRedirect(base + "?datPhongId=" + datPhongId);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void hienTrang(HttpServletRequest req, HttpServletResponse resp, Booking booking)
            throws SQLException, ServletException, IOException {
        Room phong = roomDao.layTheoId(booking.getPhongId());
        req.setAttribute("booking", booking);
        req.setAttribute("phong", phong);
        req.setAttribute("dsThietBiPhong", roomEquipmentDao.layTheoPhong(booking.getPhongId()));
        req.getRequestDispatcher("/WEB-INF/views/quanly/kiemke.jsp").forward(req, resp);
    }

    private int soNguyen(String s, int macDinh) {
        if (s == null) return macDinh;
        String chuoi = s.trim();
        if (chuoi.isEmpty()) return macDinh;
        try {
            return Integer.parseInt(chuoi);
        } catch (NumberFormatException e) {
            return macDinh;
        }
    }
}
