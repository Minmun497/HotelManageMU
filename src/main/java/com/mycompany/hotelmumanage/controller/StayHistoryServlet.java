package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.CustomerDAO;
import com.mycompany.hotelmumanage.dao.CustomerSearchDAO;
import com.mycompany.hotelmumanage.model.Customer;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

// Dùng chung cho Quản lý và Lễ tân (AuthFilter chặn theo prefix). Chỉ ĐỌC dữ liệu.
@WebServlet({"/quanly/lichsukhach", "/letan/lichsukhach"})
public class StayHistoryServlet extends HttpServlet {

    private final CustomerSearchDAO dao = new CustomerSearchDAO();
    private final CustomerDAO khachDao = new CustomerDAO();   // chỉ GỌI layTheoId, không sửa CustomerDAO

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String base = req.getContextPath() + req.getServletPath();
            req.setAttribute("base", base);
            req.setAttribute("timKhachUrl", req.getContextPath() + req.getServletPath().replace("lichsukhach", "timkhach"));
            req.setAttribute("hoaDonUrl", req.getContextPath() + req.getServletPath().replace("lichsukhach", "hoadon"));

            int khachId = soNguyen(req.getParameter("khachId"), 0);
            Customer khach = (khachId > 0) ? khachDao.layTheoId(khachId) : null;
            if (khach == null) {
                // id sai hoặc không có: báo lỗi trên trang, không văng 500
                req.setAttribute("loi", "Không tìm thấy khách");
            } else {
                req.setAttribute("khach", khach);
                req.setAttribute("dsLichSu", dao.layLichSu(khachId));
            }
            req.getRequestDispatcher("/WEB-INF/views/lichsukhach.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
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
