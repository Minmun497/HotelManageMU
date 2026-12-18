package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.ReportDAO;
import com.mycompany.hotelmumanage.model.RevenueRow;
import com.mycompany.hotelmumanage.util.RevenueUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

// /quanly/* đã được AuthFilter bảo vệ: chỉ vai trò QUAN_LY vào được. Trang này chỉ ĐỌC dữ liệu.
@WebServlet("/quanly/dashboard")
public class DashboardServlet extends HttpServlet {

    private final ReportDAO dao = new ReportDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            LocalDate homNay = LocalDate.now();

            // Doanh thu hôm nay: cộng các hóa đơn đã thanh toán có ngày tạo là hôm nay
            List<RevenueRow> hoaDonHomNay = dao.layDoanhThuTungHoaDon(homNay, homNay);

            req.setAttribute("homNay", homNay.format(DateTimeFormatter.ofPattern("dd/MM/yyyy")));
            req.setAttribute("phongO", dao.demPhong("QUA_DEM"));
            req.setAttribute("phongHop", dao.demPhong("THEO_GIO"));
            req.setAttribute("soCheckIn", dao.demCheckIn(homNay));
            req.setAttribute("soCheckOut", dao.demCheckOut(homNay));
            req.setAttribute("doanhThuHomNay", RevenueUtil.tong(hoaDonHomNay));
            req.getRequestDispatcher("/WEB-INF/views/quanly/dashboard.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
