package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.RoomTypeDAO;
import com.mycompany.hotelmumanage.model.RoomType;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

@WebServlet("/quanly/loaiphong")
public class ManageRoomTypeServlet extends HttpServlet {

    private static final List<String> HINH_THUC = List.of("QUA_DEM", "THEO_GIO");
    private final RoomTypeDAO dao = new RoomTypeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String action = req.getParameter("action");
            if ("them".equals(action)) {
                hienForm(req, resp);
            } else if ("sua".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                RoomType r = (id > 0) ? dao.layTheoId(id) : null;
                if (r == null) {
                    resp.sendRedirect(req.getContextPath() + "/quanly/loaiphong");
                    return;
                }
                req.setAttribute("loaiPhong", r);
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
        try {
            String action = req.getParameter("action");
            if ("xoa".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                if (id > 0) {
                    try {
                        dao.xoa(id);
                    } catch (SQLIntegrityConstraintViolationException e) {
                        req.setAttribute("loi", "Không xóa được: loại phòng này đang có phòng sử dụng");
                        hienDanhSach(req, resp);
                        return;
                    }
                }
            } else if ("luu".equals(action)) {
                RoomType r = new RoomType();
                String tenLoaiRaw = req.getParameter("tenLoai");
                String moTaRaw = req.getParameter("moTa");
                r.setTenLoai(tenLoaiRaw == null ? "" : tenLoaiRaw.trim());
                r.setHinhThuc(req.getParameter("hinhThuc"));
                r.setMoTa(moTaRaw == null ? "" : moTaRaw.trim());

                String loi = null;
                String idStr = req.getParameter("id");
                if (idStr != null && !idStr.trim().isEmpty()) {
                    try {
                        r.setId(Integer.parseInt(idStr.trim()));
                    } catch (NumberFormatException e) {
                        loi = "ID loại phòng không hợp lệ";
                    }
                }

                String donGiaRaw = req.getParameter("donGia");
                String sucChuaRaw = req.getParameter("sucChua");
                try {
                    r.setDonGia(Long.parseLong(donGiaRaw == null ? "" : donGiaRaw.trim()));
                    r.setSucChua(Integer.parseInt(sucChuaRaw == null ? "" : sucChuaRaw.trim()));
                    if (loi == null) {
                        if (r.getTenLoai().isEmpty()) loi = "Tên loại phòng không được để trống";
                        else if (!HINH_THUC.contains(r.getHinhThuc())) loi = "Hình thức thuê không hợp lệ";
                        else if (r.getDonGia() <= 0) loi = "Đơn giá phải lớn hơn 0";
                        else if (r.getSucChua() <= 0) loi = "Sức chứa phải lớn hơn 0";
                    }
                } catch (NumberFormatException e) {
                    if (loi == null) loi = "Đơn giá và sức chứa phải là số";
                }

                if (loi != null) {
                    req.setAttribute("loi", loi);
                    req.setAttribute("loaiPhong", r);
                    req.setAttribute("donGiaNhap", donGiaRaw);
                    req.setAttribute("sucChuaNhap", sucChuaRaw);
                    hienForm(req, resp);
                    return;
                }
                if (r.getId() == 0) dao.them(r); else dao.sua(r);
            }
            resp.sendRedirect(req.getContextPath() + "/quanly/loaiphong");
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

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        req.setAttribute("dsLoaiPhong", dao.layTatCa());
        req.getRequestDispatcher("/WEB-INF/views/quanly/loaiphong.jsp").forward(req, resp);
    }

    private void hienForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/quanly/loaiphong-form.jsp").forward(req, resp);
    }
}