package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.CustomerDAO;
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
import java.util.Collections;

@WebServlet("/khach/datphong")
public class CustomerBookingServlet extends HttpServlet {

    private final CustomerDAO customerDao = new CustomerDAO();
    private final BookingDAO bookingDao = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        HttpSession session = req.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            hienDanhSach(req, resp, user);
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

        String action = req.getParameter("action");
        if (!"huy".equals(action)) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        try {
            Customer k = customerDao.layTheoTaiKhoanId(user.getId());
            if (k == null) {
                req.setAttribute("loi", "Tài khoản chưa có hồ sơ khách hàng, vui lòng liên hệ lễ tân");
                req.setAttribute("dsDatPhong", Collections.emptyList());
                req.getRequestDispatcher("/WEB-INF/views/khachhang/donkhach.jsp").forward(req, resp);
                return;
            }

            int id = soNguyen(req.getParameter("id"), 0);
            if (!bookingDao.huyDonCuaKhach(id, k.getId())) {
                req.setAttribute("loi", "Không thể hủy đơn này (đơn không tồn tại, không phải của bạn hoặc đã được xử lý)");
                req.setAttribute("dsDatPhong", bookingDao.timTheoKhach(k.getId()));
                req.getRequestDispatcher("/WEB-INF/views/khachhang/donkhach.jsp").forward(req, resp);
                return;
            }

            resp.sendRedirect(req.getContextPath() + "/khach/datphong");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp, User user)
            throws SQLException, ServletException, IOException {
        Customer k = customerDao.layTheoTaiKhoanId(user.getId());
        if (k == null) {
            req.setAttribute("loi", "Tài khoản chưa có hồ sơ khách hàng, vui lòng liên hệ lễ tân");
            req.setAttribute("dsDatPhong", Collections.emptyList());
        } else {
            req.setAttribute("dsDatPhong", bookingDao.timTheoKhach(k.getId()));
        }
        req.getRequestDispatcher("/WEB-INF/views/khachhang/donkhach.jsp").forward(req, resp);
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
