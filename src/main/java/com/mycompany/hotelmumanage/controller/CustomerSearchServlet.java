package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.CustomerSearchDAO;
import com.mycompany.hotelmumanage.model.Customer;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

// Dùng chung cho Quản lý và Lễ tân (AuthFilter chặn theo prefix). Chỉ ĐỌC dữ liệu, form tìm dùng GET.
@WebServlet({"/quanly/timkhach", "/letan/timkhach"})
public class CustomerSearchServlet extends HttpServlet {

    private final CustomerSearchDAO dao = new CustomerSearchDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            // base và link sang trang lịch sử đều đi theo vai trò (/quanly hoặc /letan)
            String base = req.getContextPath() + req.getServletPath();
            req.setAttribute("base", base);
            req.setAttribute("lichSuUrl", req.getContextPath() + req.getServletPath().replace("timkhach", "lichsukhach"));

            String tuKhoaRaw = req.getParameter("tuKhoa");
            if (tuKhoaRaw != null) {
                String tuKhoa = tuKhoaRaw.trim();
                req.setAttribute("tuKhoa", tuKhoa);   // giữ lại chữ người dùng đã nhập
                if (tuKhoa.isEmpty()) {
                    req.setAttribute("loi", "Vui lòng nhập từ khóa (tên, SĐT hoặc CCCD)");
                } else {
                    List<Customer> dsKhach = dao.timKhach(tuKhoa);
                    req.setAttribute("daTimKiem", true);
                    req.setAttribute("dsKhach", dsKhach);
                    req.setAttribute("quaGioiHan", dsKhach.size() >= CustomerSearchDAO.TOI_DA);
                    req.setAttribute("toiDa", CustomerSearchDAO.TOI_DA);
                }
            }
            req.getRequestDispatcher("/WEB-INF/views/timkhach.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
