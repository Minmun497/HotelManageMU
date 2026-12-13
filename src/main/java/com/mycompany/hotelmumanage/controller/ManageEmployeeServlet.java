package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.EmployeeDAO;
import com.mycompany.hotelmumanage.dao.UserDAO;
import com.mycompany.hotelmumanage.model.Employee;
import com.mycompany.hotelmumanage.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/quanly/nhanvien")
public class ManageEmployeeServlet extends HttpServlet {

    private final EmployeeDAO dao = new EmployeeDAO();
    private final UserDAO userDao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!laQuanLy(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        String baseUrl = req.getContextPath() + "/quanly/nhanvien";
        try {
            String action = req.getParameter("action");
            if ("sua".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                Employee emp = (id > 0) ? dao.layTheoId(id) : null;
                if (emp == null) {
                    resp.sendRedirect(baseUrl);
                    return;
                }
                req.setAttribute("nhanVien", emp);
                req.getRequestDispatcher("/WEB-INF/views/quanly/nhanvien-form.jsp").forward(req, resp);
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
        if (!laQuanLy(req)) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        String baseUrl = req.getContextPath() + "/quanly/nhanvien";
        User currentUser = (User) req.getSession().getAttribute("user");

        try {
            String action = req.getParameter("action");

            if ("doiTrangThai".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                Employee emp = (id > 0) ? dao.layTheoId(id) : null;
                if (emp != null && emp.getTaiKhoanId() != null) {
                    if (currentUser != null && emp.getTaiKhoanId() == currentUser.getId()) {
                        req.setAttribute("loi", "Không thể tự khóa tài khoản đang đăng nhập");
                        hienDanhSach(req, resp);
                        return;
                    }
                    String moi = "KHOA".equals(emp.getTrangThai()) ? "HOAT_DONG" : "KHOA";
                    dao.doiTrangThaiTaiKhoan(emp.getTaiKhoanId(), moi);
                }
                resp.sendRedirect(baseUrl);
                return;
            }

            if ("luu".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                String hoTen = trimOrEmpty(req.getParameter("hoTen"));
                String vaiTro = trimOrEmpty(req.getParameter("vaiTro"));
                if (!"QUAN_LY".equals(vaiTro)) {
                    vaiTro = "LE_TAN";
                }
                String chucVu = "QUAN_LY".equals(vaiTro) ? "Quản lý" : "Lễ tân";

                if (id == 0) {
                    String tenDangNhap = trimOrEmpty(req.getParameter("tenDangNhap"));
                    String matKhau = trimOrEmpty(req.getParameter("matKhau"));

                    Employee empNhap = new Employee();
                    empNhap.setHoTen(hoTen);
                    empNhap.setVaiTro(vaiTro);
                    empNhap.setChucVu(chucVu);
                    empNhap.setTenDangNhap(tenDangNhap);

                    String loi = null;
                    if (hoTen.isEmpty()) {
                        loi = "Họ tên nhân viên không được để trống";
                    } else if (tenDangNhap.isEmpty() || !tenDangNhap.matches("[a-zA-Z0-9_]{3,30}")) {
                        loi = "Tên đăng nhập từ 3-30 ký tự (chữ, số, dấu gạch dưới)";
                    } else if (userDao.tonTaiTenDangNhap(tenDangNhap)) {
                        loi = "Tên đăng nhập đã tồn tại";
                    } else if (matKhau.length() < 4) {
                        loi = "Mật khẩu phải từ 4 ký tự trở lên";
                    }

                    if (loi != null) {
                        req.setAttribute("loiThem", loi);
                        req.setAttribute("nvNhap", empNhap);
                        hienDanhSach(req, resp);
                        return;
                    }

                    dao.themNhanVienVaTaiKhoan(hoTen, chucVu, vaiTro, tenDangNhap, matKhau);
                } else {
                    Employee hienTai = dao.layTheoId(id);
                    if (hienTai == null) {
                        resp.sendRedirect(baseUrl);
                        return;
                    }
                    String matKhauMoi = trimOrEmpty(req.getParameter("matKhauMoi"));

                    String loi = null;
                    if (hoTen.isEmpty()) {
                        loi = "Họ tên nhân viên không được để trống";
                    } else if (!matKhauMoi.isEmpty() && matKhauMoi.length() < 4) {
                        loi = "Mật khẩu mới phải từ 4 ký tự trở lên";
                    } else if (currentUser != null && hienTai.getTaiKhoanId() != null
                            && hienTai.getTaiKhoanId() == currentUser.getId()
                            && !"QUAN_LY".equals(vaiTro)) {
                        loi = "Không thể tự hạ quyền tài khoản đang đăng nhập";
                    }

                    if (loi != null) {
                        hienTai.setHoTen(hoTen);
                        hienTai.setVaiTro(vaiTro);
                        hienTai.setChucVu(chucVu);
                        req.setAttribute("loi", loi);
                        req.setAttribute("nhanVien", hienTai);
                        req.getRequestDispatcher("/WEB-INF/views/quanly/nhanvien-form.jsp").forward(req, resp);
                        return;
                    }

                    dao.sua(id, hoTen, chucVu, vaiTro, matKhauMoi);
                }
            }

            resp.sendRedirect(baseUrl);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        String tuKhoa = trimOrEmpty(req.getParameter("tuKhoa"));
        String kw = tuKhoa.toLowerCase();

        List<Employee> tatCa = dao.layTatCa();
        List<Employee> ketQua = new ArrayList<>();
        for (Employee emp : tatCa) {
            String ma = String.valueOf(emp.getId());
            if (kw.isEmpty()
                    || ma.contains(kw)
                    || (emp.getHoTen() != null && emp.getHoTen().toLowerCase().contains(kw))
                    || (emp.getChucVu() != null && emp.getChucVu().toLowerCase().contains(kw))
                    || (emp.getTenDangNhap() != null && emp.getTenDangNhap().toLowerCase().contains(kw))) {
                ketQua.add(emp);
            }
        }

        req.setAttribute("dsNhanVien", ketQua);
        req.setAttribute("tuKhoa", tuKhoa);
        req.getRequestDispatcher("/WEB-INF/views/quanly/nhanvien.jsp").forward(req, resp);
    }

    private boolean laQuanLy(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;
        return u != null && "QUAN_LY".equals(u.getVaiTro());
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