package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.ServiceDAO;
import com.mycompany.hotelmumanage.model.Service;
import com.mycompany.hotelmumanage.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

@WebServlet({"/quanly/dichvu", "/letan/dichvu"})
public class ManageServiceServlet extends HttpServlet {

    private static final List<String> LOAI = List.of("PHONG", "SPA", "PHONG_HOP", "DUA_DON");
    private final ServiceDAO dao = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        boolean quanLy = laQuanLy(req);
        String baseUrl = duongDanGoc(req, quanLy);
        try {
            String action = req.getParameter("action");
            if (!quanLy && ("them".equals(action) || "sua".equals(action)
                    || "xoa".equals(action) || "luu".equals(action))) {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
            if ("them".equals(action)) {
                hienForm(req, resp);
            } else if ("sua".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                Service s = (id > 0) ? dao.layTheoId(id) : null;
                if (s == null) {
                    resp.sendRedirect(baseUrl);
                    return;
                }
                req.setAttribute("dichVu", s);
                hienForm(req, resp);
            } else {
                hienDanhSach(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        boolean quanLy = laQuanLy(req);
        if (!quanLy) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        String baseUrl = duongDanGoc(req, quanLy);

        try {
            String action = req.getParameter("action");
            if ("xoa".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                if (id > 0) {
                    try {
                        dao.xoa(id);
                    } catch (SQLIntegrityConstraintViolationException e) {
                        req.setAttribute("loi", "Không xóa được: dịch vụ đã được sử dụng. Hãy bỏ tick \"Đang bán\" để ngừng bán.");
                        hienDanhSach(req, resp);
                        return;
                    }
                }
            } else if ("luu".equals(action)) {
                Service s = new Service();
                String tenRaw = req.getParameter("tenDichVu");
                s.setTenDichVu(tenRaw == null ? "" : tenRaw.trim());
                s.setLoai(req.getParameter("loai"));
                s.setDangBan(req.getParameter("dangBan") != null);

                String loi = null;
                String idStr = req.getParameter("id");
                if (idStr != null && !idStr.trim().isEmpty()) {
                    try {
                        s.setId(Integer.parseInt(idStr.trim()));
                    } catch (NumberFormatException e) {
                        loi = "ID dịch vụ không hợp lệ";
                    }
                }

                String donGiaRaw = req.getParameter("donGia");
                try {
                    s.setDonGia(Long.parseLong(donGiaRaw == null ? "" : donGiaRaw.trim()));
                    if (loi == null) {
                        if (s.getTenDichVu().isEmpty()) loi = "Tên dịch vụ không được để trống";
                        else if (s.getTenDichVu().length() > 100) loi = "Tên dịch vụ tối đa 100 ký tự";
                        else if (!LOAI.contains(s.getLoai())) loi = "Loại dịch vụ không hợp lệ";
                        else if (s.getDonGia() <= 0 || s.getDonGia() > 999_999_999_999L) loi = "Đơn giá phải từ 1 đến 999.999.999.999";
                    }
                } catch (NumberFormatException e) {
                    if (loi == null) loi = "Đơn giá phải là số";
                }

                if (loi != null) {
                    req.setAttribute("loi", loi);
                    req.setAttribute("dichVu", s);
                    req.setAttribute("donGiaNhap", donGiaRaw);
                    hienForm(req, resp);
                    return;
                }
                if (s.getId() == 0) dao.them(s); else dao.sua(s);
            }
            resp.sendRedirect(baseUrl);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private boolean laQuanLy(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;
        return u != null && "QUAN_LY".equals(u.getVaiTro());
    }

    private String duongDanGoc(HttpServletRequest req, boolean quanLy) {
        return req.getContextPath() + (quanLy ? "/quanly/dichvu" : "/letan/dichvu");
    }

    private int soNguyen(String s, int macDinh) {
        try {
            return Integer.parseInt(s == null ? "" : s.trim());
        } catch (NumberFormatException e) {
            return macDinh;
        }
    }

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        req.setAttribute("dsDichVu", dao.layTatCa());
        req.getRequestDispatcher("/WEB-INF/views/quanly/dichvu.jsp").forward(req, resp);
    }

    private void hienForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/quanly/dichvu-form.jsp").forward(req, resp);
    }
}