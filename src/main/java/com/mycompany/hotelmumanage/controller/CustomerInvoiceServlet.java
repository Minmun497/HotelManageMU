package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.CustomerDAO;
import com.mycompany.hotelmumanage.dao.InvoiceDAO;
import com.mycompany.hotelmumanage.dao.ServiceUsageDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Customer;
import com.mycompany.hotelmumanage.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/khach/hoadon")
public class CustomerInvoiceServlet extends HttpServlet {

    private final CustomerDAO customerDao = new CustomerDAO();
    private final BookingDAO bookingDao = new BookingDAO();
    private final InvoiceDAO invoiceDao = new InvoiceDAO();
    private final ServiceUsageDAO usageDao = new ServiceUsageDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            Customer k = customerDao.layTheoTaiKhoanId(user.getId());
            if (k == null) {
                req.setAttribute("loi", "Tài khoản chưa có hồ sơ khách hàng, vui lòng liên hệ lễ tân");
                hienTrang(req, resp);
                return;
            }

            int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
            Booking b = bookingDao.layTheoId(datPhongId);
            if (b == null || b.getKhachHangId() != k.getId()) {
                req.setAttribute("loi", "Không tìm thấy hóa đơn");
                hienTrang(req, resp);
                return;
            }
            if (!"DA_TRA_PHONG".equals(b.getTrangThai())) {
                req.setAttribute("loi", "Đơn này chưa trả phòng nên chưa có hóa đơn");
                hienTrang(req, resp);
                return;
            }

            InvoiceServlet.napDuLieuHoaDon(req, b, invoiceDao, usageDao);
            hienTrang(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void hienTrang(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/khachhang/hoadon-khach.jsp").forward(req, resp);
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
