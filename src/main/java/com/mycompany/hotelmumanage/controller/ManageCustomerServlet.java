package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.CustomerDAO;
import com.mycompany.hotelmumanage.model.Customer;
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
import java.util.ArrayList;
import java.util.List;

@WebServlet({"/quanly/khachhang", "/letan/khachhang"})
public class ManageCustomerServlet extends HttpServlet {

    private static final int SO_DONG = 10;
    private final CustomerDAO dao = new CustomerDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String baseUrl = duongDanGoc(req);
        try {
            String action = req.getParameter("action");
            if ("sua".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                Customer c = (id > 0) ? dao.layTheoId(id) : null;
                if (c == null) {
                    resp.sendRedirect(baseUrl);
                    return;
                }
                req.setAttribute("khachHang", c);
                req.getRequestDispatcher("/WEB-INF/views/khachhang/khachhang-form.jsp").forward(req, resp);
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
        String baseUrl = duongDanGoc(req);
        try {
            String action = req.getParameter("action");

            if ("xoa".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                if (id > 0) {
                    try {
                        if (!dao.xoa(id)) {
                            req.setAttribute("loi", "Không xóa được: khách hàng đã có tài khoản đăng nhập");
                            hienDanhSach(req, resp);
                            return;
                        }
                    } catch (SQLIntegrityConstraintViolationException e) {
                        req.setAttribute("loi", "Không xóa được: khách hàng này đã có lịch sử đặt phòng");
                        hienDanhSach(req, resp);
                        return;
                    }
                }
                resp.sendRedirect(baseUrl);
                return;
            }

            if ("luu".equals(action)) {
                Customer c = new Customer();
                int id = soNguyen(req.getParameter("id"), 0);
                c.setId(id);

                String hoTen = trimOrEmpty(req.getParameter("hoTen"));
                String sdt = trimOrEmpty(req.getParameter("sdt"));
                String cccd = trimOrEmpty(req.getParameter("cccd"));
                String email = trimOrEmpty(req.getParameter("email"));
                String diaChi = trimOrEmpty(req.getParameter("diaChi"));

                c.setHoTen(hoTen);
                c.setSdt(sdt);
                c.setCccd(cccd.isEmpty() ? null : cccd);
                c.setEmail(email.isEmpty() ? null : email);
                c.setDiaChi(diaChi.isEmpty() ? null : diaChi);

                String loi = kiemTraHopLe(id, hoTen, sdt, cccd, email);

                if (id == 0) {
                    if (loi != null) {
                        req.setAttribute("loiThem", loi);
                        req.setAttribute("khachNhap", c);
                        hienDanhSach(req, resp);
                        return;
                    }
                    dao.them(c);
                } else {
                    if (loi != null) {
                        req.setAttribute("loi", loi);
                        req.setAttribute("khachHang", c);
                        req.getRequestDispatcher("/WEB-INF/views/khachhang/khachhang-form.jsp").forward(req, resp);
                        return;
                    }
                    dao.sua(c);
                }
            }

            resp.sendRedirect(baseUrl);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private String kiemTraHopLe(int idBoQua, String hoTen, String sdt, String cccd, String email)
            throws SQLException {
        if (hoTen.isEmpty()) {
            return "Họ tên không được để trống";
        }
        if (sdt.isEmpty()) {
            return "Số điện thoại không được để trống";
        }
        if (!sdt.matches("0\\d{9}")) {
            return "Số điện thoại phải gồm 10 chữ số và bắt đầu bằng 0";
        }
        if (dao.tonTaiSdt(sdt, idBoQua)) {
            return "Số điện thoại đã tồn tại";
        }
        if (!cccd.isEmpty()) {
            if (!cccd.matches("\\d{12}")) {
                return "CCCD phải gồm đúng 12 chữ số";
            }
            if (dao.tonTaiCccd(cccd, idBoQua)) {
                return "Số CCCD đã tồn tại";
            }
        }
        if (!email.isEmpty() && !email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
            return "Email không đúng định dạng";
        }
        return null;
    }

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        String tuKhoa = trimOrEmpty(req.getParameter("tuKhoa"));
        String kw = tuKhoa.toLowerCase();

        List<Customer> tatCa = dao.layTatCa();
        List<Customer> ketQua = new ArrayList<>();
        for (Customer kh : tatCa) {
            if (kw.isEmpty()
                    || (kh.getHoTen() != null && kh.getHoTen().toLowerCase().contains(kw))
                    || (kh.getSdt() != null && kh.getSdt().toLowerCase().contains(kw))
                    || (kh.getCccd() != null && kh.getCccd().toLowerCase().contains(kw))) {
                ketQua.add(kh);
            }
        }

        int tongSo = ketQua.size();
        int tongTrang = Math.max(1, (int) Math.ceil((double) tongSo / SO_DONG));
        int trang = soNguyen(req.getParameter("trang"), 1);
        if (trang < 1) trang = 1;
        if (trang > tongTrang) trang = tongTrang;

        int batDau = (trang - 1) * SO_DONG;
        int ketThuc = Math.min(batDau + SO_DONG, tongSo);
        List<Customer> dsTrang = (batDau < tongSo) ? ketQua.subList(batDau, ketThuc) : List.of();

        req.setAttribute("dsKhachHang", dsTrang);
        req.setAttribute("tuKhoa", tuKhoa);
        req.setAttribute("trang", trang);
        req.setAttribute("tongTrang", tongTrang);
        req.setAttribute("tongSo", tongSo);
        req.getRequestDispatcher("/WEB-INF/views/khachhang/khachhang.jsp").forward(req, resp);
    }

    private String duongDanGoc(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;
        boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());
        return req.getContextPath() + (quanLy ? "/quanly/khachhang" : "/letan/khachhang");
    }

    private String trimOrEmpty(String s) {
        return (s == null) ? "" : s.trim();
    }

    private int soNguyen(String s, int macDinh) {
        if (s == null) return macDinh;
        try {
            return Integer.parseInt(s.trim());
        } catch (NumberFormatException e) {
            return macDinh;
        }
    }
}