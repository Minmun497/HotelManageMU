package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.ProfileDAO;
import com.mycompany.hotelmumanage.model.Profile;
import com.mycompany.hotelmumanage.model.User;
import com.mycompany.hotelmumanage.util.CsrfUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

// Một servlet dùng chung cho 3 vai trò. AuthFilter vẫn chặn theo prefix /quanly, /letan, /khach.
@WebServlet({"/quanly/hoso", "/letan/hoso", "/khach/hoso"})
public class ProfileServlet extends HttpServlet {

    private final ProfileDAO dao = new ProfileDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        User user = nguoiDung(req);
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        try {
            Profile hoSo = dao.layHoSo(user.getId(), laKhach(user));
            hienTrang(req, resp, user, hoSo);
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
        User user = nguoiDung(req);
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        String base = req.getContextPath() + req.getServletPath();
        try {
            String action = req.getParameter("action");
            if ("luuhoso".equals(action)) {
                luuHoSo(req, resp, user, base);
            } else if ("doimatkhau".equals(action)) {
                doiMatKhau(req, resp, user, base);
            } else {
                resp.sendRedirect(base);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void luuHoSo(HttpServletRequest req, HttpServletResponse resp, User user, String base)
            throws SQLException, ServletException, IOException {
        boolean laKhach = laKhach(user);
        if (dao.layHoSo(user.getId(), laKhach) == null) {
            hienTrang(req, resp, user, null);   // chưa có hồ sơ: báo lỗi, không sửa gì
            return;
        }

        Profile p = new Profile();
        p.setHoTen(giaTri(req.getParameter("hoTen")));
        String sdt = giaTri(req.getParameter("sdt"));
        p.setSdt(sdt.isEmpty() ? null : sdt);
        String email = giaTri(req.getParameter("email"));
        String diaChi = giaTri(req.getParameter("diaChi"));
        if (laKhach) {
            p.setEmail(email.isEmpty() ? null : email);
            p.setDiaChi(diaChi.isEmpty() ? null : diaChi);
        }

        String loi = null;
        if (p.getHoTen().isEmpty()) loi = "Họ tên không được để trống";
        else if (p.getHoTen().length() > 100) loi = "Họ tên tối đa 100 ký tự";
        else if (!sdt.isEmpty() && !sdt.matches("0[0-9]{9}")) loi = "SĐT phải đúng 10 số và bắt đầu bằng 0";
        else if (laKhach && email.length() > 100) loi = "Email tối đa 100 ký tự";
        else if (laKhach && !email.isEmpty() && !email.matches("[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}")) loi = "Email không đúng dạng";
        else if (laKhach && diaChi.length() > 255) loi = "Địa chỉ tối đa 255 ký tự";
        else if (laKhach && !sdt.isEmpty() && dao.sdtThuocKhachKhac(sdt, user.getId())) loi = "SĐT đã được khách khác sử dụng";

        if (loi != null) {
            req.setAttribute("loi", loi);
            hienTrang(req, resp, user, p);   // giữ lại chữ người dùng đã nhập
            return;
        }

        if (laKhach) dao.luuKhach(user.getId(), p); else dao.luuNhanVien(user.getId(), p);
        resp.sendRedirect(base + "?ok=hoso");
    }

    private void doiMatKhau(HttpServletRequest req, HttpServletResponse resp, User user, String base)
            throws SQLException, ServletException, IOException {
        // Mật khẩu không trim, không in lại ra trang
        String cuRaw = req.getParameter("matKhauCu");
        String moiRaw = req.getParameter("matKhauMoi");
        String nhapLaiRaw = req.getParameter("nhapLai");
        String cu = (cuRaw == null) ? "" : cuRaw;
        String moi = (moiRaw == null) ? "" : moiRaw;
        String nhapLai = (nhapLaiRaw == null) ? "" : nhapLaiRaw;

        String loi = null;
        if (cu.isEmpty()) loi = "Vui lòng nhập mật khẩu cũ";
        else if (moi.length() < 6) loi = "Mật khẩu mới phải có ít nhất 6 ký tự";
        else if (moi.length() > 72) loi = "Mật khẩu mới tối đa 72 ký tự";
        else if (!moi.equals(nhapLai)) loi = "Nhập lại mật khẩu không khớp";
        else if (!dao.matKhauCuDung(user.getId(), cu)) loi = "Mật khẩu cũ không đúng";

        if (loi != null) {
            req.setAttribute("loiMatKhau", loi);
            hienTrang(req, resp, user, dao.layHoSo(user.getId(), laKhach(user)));
            return;
        }
        dao.doiMatKhau(user.getId(), moi);
        resp.sendRedirect(base + "?ok=matkhau");
    }

    // Người đang đăng nhập lấy từ session (id không bao giờ lấy từ form)
    private User nguoiDung(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return (session == null) ? null : (User) session.getAttribute("user");
    }

    private boolean laKhach(User user) {
        return "KHACH_HANG".equals(user.getVaiTro());
    }

    private String giaTri(String s) {
        return (s == null) ? "" : s.trim();
    }

    private void hienTrang(HttpServletRequest req, HttpServletResponse resp, User user, Profile hoSo)
            throws ServletException, IOException {
        if (hoSo == null) {
            req.setAttribute("loi", "Tài khoản này chưa có hồ sơ, hãy liên hệ quản lý");
        }
        req.setAttribute("base", req.getContextPath() + req.getServletPath());   // link đúng theo vai trò
        req.setAttribute("hoSo", hoSo);
        req.setAttribute("laKhach", laKhach(user));
        req.getRequestDispatcher("/WEB-INF/views/hoso.jsp").forward(req, resp);
    }
}