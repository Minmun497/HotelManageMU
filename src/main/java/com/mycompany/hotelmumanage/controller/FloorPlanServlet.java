package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.FloorPlanDAO;
import com.mycompany.hotelmumanage.dao.RoomTypeDAO;
import com.mycompany.hotelmumanage.model.User;
import com.mycompany.hotelmumanage.util.FloorPlanUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

// Dùng chung cho Quản lý và Lễ tân (AuthFilter chặn theo prefix). Chỉ HIỂN THỊ, không đổi trạng thái.
@WebServlet({"/quanly/sodophong", "/letan/sodophong"})
public class FloorPlanServlet extends HttpServlet {

    private static final String[] FLASH_KEYS = {
        "flashOk", "flashLoi", "flashPhongMoi",
        "flashMoModal", "flashSoPhong", "flashTang", "flashLoaiPhongId", "flashTenTang"
    };

    private final FloorPlanDAO dao = new FloorPlanDAO();
    private final RoomTypeDAO loaiDao = new RoomTypeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            HttpSession session = req.getSession(false);
            User u = (session != null) ? (User) session.getAttribute("user") : null;
            boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());

            if (session != null) {
                for (String key : FLASH_KEYS) {
                    Object val = session.getAttribute(key);
                    if (val != null) {
                        if (quanLy || "flashOk".equals(key) || "flashLoi".equals(key)) {
                            req.setAttribute(key, val);
                        }
                        session.removeAttribute(key);
                    }
                }
            }

            req.setAttribute("base", req.getContextPath() + req.getServletPath());
            req.setAttribute("dsNhom", FloorPlanUtil.nhomTheoTang(dao.layTatCa()));
            if (quanLy) {
                req.setAttribute("dsLoaiPhong", loaiDao.layTatCa());
            }
            req.getRequestDispatcher("/WEB-INF/views/sodophong.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
