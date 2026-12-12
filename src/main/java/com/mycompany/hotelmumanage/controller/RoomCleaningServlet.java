package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.RoomDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet({"/quanly/donxong", "/letan/donxong"})
public class RoomCleaningServlet extends HttpServlet {

    private final RoomDAO dao = new RoomDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            hienDanhSach(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int id = soNguyen(req.getParameter("id"), 0);
            if (!dao.donXong(id)) {
                req.setAttribute("loi", "Không thể đổi: phòng không tồn tại hoặc không còn ở trạng thái đang dọn");
                hienDanhSach(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + req.getServletPath());
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        req.setAttribute("dsPhongCan", dao.layPhongCanDon());
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        req.getRequestDispatcher("/WEB-INF/views/quanly/donxong.jsp").forward(req, resp);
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
