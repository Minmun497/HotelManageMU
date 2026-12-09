package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String tenDangNhap = cat(req.getParameter("tenDangNhap"));
        String matKhau = req.getParameter("matKhau");
        if (matKhau == null) matKhau = "";
        String xacNhan = req.getParameter("xacNhanMatKhau");
        String hoTen = cat(req.getParameter("hoTen"));
        String sdt = cat(req.getParameter("sdt"));
        String email = cat(req.getParameter("email"));

        String loi = null;
        try {
            UserDAO dao = new UserDAO();
            if (tenDangNhap.isEmpty() || hoTen.isEmpty() || sdt.isEmpty() || matKhau.isEmpty()) {
                loi = "Vui lòng điền đủ họ tên, SĐT, tên đăng nhập và mật khẩu";
            } else if (!sdt.matches("0\\d{9}")) {
                loi = "SĐT phải gồm đúng 10 chữ số, bắt đầu bằng 0";
            } else if (!email.isEmpty() && !email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
                loi = "Email không hợp lệ";
            } else if (matKhau.length() < 6) {
                loi = "Mật khẩu phải từ 6 ký tự trở lên";
            } else if (!matKhau.equals(xacNhan)) {
                loi = "Mật khẩu nhập lại không khớp";
            } else if (dao.tonTaiTenDangNhap(tenDangNhap)) {
                loi = "Tên đăng nhập đã được dùng";
            } else if (dao.tonTaiSdt(sdt)) {
                loi = "SĐT đã được sử dụng, vui lòng liên hệ lễ tân";
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
                req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
                return;
            }

            dao.dangKyKhach(tenDangNhap, matKhau, hoTen, sdt, email.isEmpty() ? null : email);
            resp.sendRedirect(req.getContextPath() + "/login?dk=ok");
        } catch (SQLIntegrityConstraintViolationException e) {
            req.setAttribute("loi", "Tên đăng nhập hoặc số điện thoại đã được sử dụng");
            req.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private String cat(String s) {
        return s == null ? "" : s.trim();
    }
}