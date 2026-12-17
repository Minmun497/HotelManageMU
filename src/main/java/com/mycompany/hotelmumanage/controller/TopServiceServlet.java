package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.TopServiceDAO;
import com.mycompany.hotelmumanage.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.Collections;
import java.util.List;

@WebServlet("/quanly/dichvubanchay")
public class TopServiceServlet extends HttpServlet {

    private final TopServiceDAO dao = new TopServiceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (!"QUAN_LY".equals(user.getVaiTro())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String tuRaw = req.getParameter("tuNgay");
        String denRaw = req.getParameter("denNgay");

        String tuNgay;
        String denNgay;
        String loi = null;
        List<Object[]> dsBanChay = Collections.emptyList();

        try {
            if (tuRaw == null && denRaw == null) {
                LocalDate den = LocalDate.now();
                LocalDate tu = den.minusDays(30);
                tuNgay = tu.toString();
                denNgay = den.toString();
                dsBanChay = dao.layBanChay(tu, den);
            } else {
                tuNgay = (tuRaw == null) ? "" : tuRaw;
                denNgay = (denRaw == null) ? "" : denRaw;

                String tuChuoi = tuNgay.trim();
                String denChuoi = denNgay.trim();

                if (tuChuoi.isEmpty() || denChuoi.isEmpty()) {
                    loi = "Vui lòng chọn đầy đủ từ ngày và đến ngày";
                } else {
                    try {
                        LocalDate tu = LocalDate.parse(tuChuoi);
                        LocalDate den = LocalDate.parse(denChuoi);
                        if (tu.isAfter(den)) {
                            loi = "Từ ngày phải nhỏ hơn hoặc bằng đến ngày";
                        } else {
                            dsBanChay = dao.layBanChay(tu, den);
                        }
                    } catch (DateTimeParseException e) {
                        loi = "Định dạng ngày không hợp lệ";
                    }
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        if (loi != null) {
            req.setAttribute("loi", loi);
        }
        req.setAttribute("dsBanChay", dsBanChay);
        req.setAttribute("tuNgay", tuNgay);
        req.setAttribute("denNgay", denNgay);
        req.getRequestDispatcher("/WEB-INF/views/quanly/dichvubanchay.jsp").forward(req, resp);
    }
}
