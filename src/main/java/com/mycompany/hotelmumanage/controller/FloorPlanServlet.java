package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.FloorPlanDAO;
import com.mycompany.hotelmumanage.util.FloorPlanUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

// Dùng chung cho Quản lý và Lễ tân (AuthFilter chặn theo prefix). Chỉ HIỂN THỊ, không đổi trạng thái.
@WebServlet({"/quanly/sodophong", "/letan/sodophong"})
public class FloorPlanServlet extends HttpServlet {

    private final FloorPlanDAO dao = new FloorPlanDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setAttribute("base", req.getContextPath() + req.getServletPath());
            req.setAttribute("dsNhom", FloorPlanUtil.nhomTheoTang(dao.layTatCa()));
            req.getRequestDispatcher("/WEB-INF/views/sodophong.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
