package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.EquipmentDAO;
import com.mycompany.hotelmumanage.model.Equipment;
import com.mycompany.hotelmumanage.util.CsrfUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;

@WebServlet("/quanly/thietbi")
public class ManageEquipmentServlet extends HttpServlet {

    private final EquipmentDAO dao = new EquipmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String action = req.getParameter("action");
            if ("them".equals(action)) {
                hienForm(req, resp);
            } else if ("sua".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                Equipment t = (id > 0) ? dao.layTheoId(id) : null;
                if (t == null) {
                    resp.sendRedirect(req.getContextPath() + "/quanly/thietbi");
                    return;
                }
                req.setAttribute("thietBi", t);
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
        // Kiểm tra CSRF trước mọi việc khác
        if (!CsrfUtil.hopLe(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        try {
            String action = req.getParameter("action");
            if ("xoa".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                if (id > 0) {
                    try {
                        dao.xoa(id);
                    } catch (SQLIntegrityConstraintViolationException e) {
                        req.setAttribute("loi", "Không xóa được: thiết bị đang được gán cho phòng. Hãy gỡ khỏi các phòng trước.");
                        hienDanhSach(req, resp);
                        return;
                    }
                }
            } else if ("luu".equals(action)) {
                Equipment t = new Equipment();

                String tenRaw = req.getParameter("tenThietBi");
                t.setTenThietBi(tenRaw == null ? "" : tenRaw.trim());

                // loai và moTa không bắt buộc: để trống thì lưu NULL
                String loaiRaw = req.getParameter("loai");
                String loai = (loaiRaw == null) ? "" : loaiRaw.trim();
                t.setLoai(loai.isEmpty() ? null : loai);

                String moTaRaw = req.getParameter("moTa");
                String moTa = (moTaRaw == null) ? "" : moTaRaw.trim();
                t.setMoTa(moTa.isEmpty() ? null : moTa);

                String loi = null;
                String idStr = req.getParameter("id");
                if (idStr != null && !idStr.trim().isEmpty()) {
                    try {
                        t.setId(Integer.parseInt(idStr.trim()));
                    } catch (NumberFormatException e) {
                        loi = "ID thiết bị không hợp lệ";
                    }
                }

                if (loi == null) {
                    if (t.getTenThietBi().isEmpty()) loi = "Tên thiết bị không được để trống";
                    else if (t.getTenThietBi().length() > 100) loi = "Tên thiết bị tối đa 100 ký tự";
                    else if (loai.length() > 50) loi = "Loại tối đa 50 ký tự";
                    else if (moTa.length() > 255) loi = "Mô tả tối đa 255 ký tự";
                }

                String donGiaRaw = req.getParameter("donGia");
                String donGiaTrim = (donGiaRaw == null) ? "" : donGiaRaw.trim();
                if (donGiaTrim.isEmpty()) {
                    if (loi == null) loi = "Giá đền bù không được để trống";
                } else {
                    try {
                        long donGia = Long.parseLong(donGiaTrim);
                        t.setDonGia(donGia);
                        if (loi == null) {
                            if (donGia < 0 || donGiaTrim.startsWith("+")) {
                                loi = "Giá đền bù phải là số nguyên >= 0";
                            } else if (donGia > 999_999_999_999L) {
                                loi = "Giá đền bù tối đa 999.999.999.999";
                            }
                        }
                    } catch (NumberFormatException e) {
                        if (loi == null) loi = "Giá đền bù phải là số nguyên >= 0";
                    }
                }

                // Đang sửa mà thiết bị đã bị xóa mất thì quay về danh sách
                if (loi == null && t.getId() != 0 && dao.layTheoId(t.getId()) == null) {
                    resp.sendRedirect(req.getContextPath() + "/quanly/thietbi");
                    return;
                }

                if (loi != null) {
                    req.setAttribute("loi", loi);
                    req.setAttribute("thietBi", t);   // giữ lại chữ người dùng đã nhập
                    req.setAttribute("donGiaNhap", donGiaRaw == null ? "" : donGiaRaw);
                    hienForm(req, resp);
                    return;
                }
                if (t.getId() == 0) dao.them(t); else dao.sua(t);
            }
            resp.sendRedirect(req.getContextPath() + "/quanly/thietbi");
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
        req.setAttribute("dsThietBi", dao.layTatCa());
        req.getRequestDispatcher("/WEB-INF/views/quanly/thietbi.jsp").forward(req, resp);
    }

    private void hienForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/quanly/thietbi-form.jsp").forward(req, resp);
    }
}