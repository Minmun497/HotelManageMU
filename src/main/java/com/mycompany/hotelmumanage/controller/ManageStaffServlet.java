package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.StaffDAO;
import com.mycompany.hotelmumanage.dao.UserDAO;
import com.mycompany.hotelmumanage.model.Staff;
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
import java.sql.SQLIntegrityConstraintViolationException;

// /quanly/* đã được AuthFilter bảo vệ: chỉ vai trò QUAN_LY vào được
@WebServlet("/quanly/nhanvien")
public class ManageStaffServlet extends HttpServlet {

    private final StaffDAO dao = new StaffDAO();
    private final UserDAO userDao = new UserDAO();   // chỉ GỌI tonTaiTenDangNhap, không sửa UserDAO

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String action = req.getParameter("action");
            if ("them".equals(action)) {
                hienForm(req, resp);
            } else if ("sua".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                Staff s = (id > 0) ? dao.layTheoId(id) : null;
                if (s == null) {
                    req.setAttribute("loi", "Nhân viên không tồn tại");
                    hienDanhSach(req, resp);
                    return;
                }
                req.setAttribute("nhanVien", s);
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
            if ("luu".equals(action)) {
                luu(req, resp);
                return;
            }

            // Các thao tác còn lại cùng cần một nhân viên có sẵn
            int id = soNguyen(req.getParameter("id"), 0);
            Staff s = (id > 0) ? dao.layTheoId(id) : null;
            String loi = null;
            if ("datlaimatkhau".equals(action)) {
                loi = datLaiMatKhau(req, s);
                if (loi == null) {
                    resp.sendRedirect(req.getContextPath() + "/quanly/nhanvien?ok=mk");
                    return;
                }
            } else if ("doitrangthai".equals(action)) {
                loi = doiTrangThai(req, s);
            }
            // Không có action "xoa": nhân viên không được xóa, chỉ khóa

            if (loi != null) {
                req.setAttribute("loi", loi);
                hienDanhSach(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/quanly/nhanvien");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // Thêm mới (id rỗng) hoặc sửa (có id)
    private void luu(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        Staff s = new Staff();
        String loi = null;

        // --- id: rỗng = thêm mới ---
        String idStr = giaTri(req.getParameter("id"));
        boolean themMoi = idStr.isEmpty();
        Staff cu = null;
        if (!themMoi) {
            int id = soNguyen(idStr, 0);
            cu = (id > 0) ? dao.layTheoId(id) : null;
            if (cu == null) {
                req.setAttribute("loi", "Nhân viên không tồn tại");
                hienDanhSach(req, resp);
                return;
            }
            s.setId(id);
            s.setTenDangNhap(cu.getTenDangNhap());   // tên đăng nhập luôn lấy từ DB, bỏ qua form
            s.setVaiTro(cu.getVaiTro());
            s.setTaiKhoanId(cu.getTaiKhoanId());
        }

        // --- thông tin chung ---
        s.setHoTen(giaTri(req.getParameter("hoTen")));
        String sdt = giaTri(req.getParameter("sdt"));
        String chucVu = giaTri(req.getParameter("chucVu"));
        s.setSdt(sdt.isEmpty() ? null : sdt);
        s.setChucVu(chucVu.isEmpty() ? null : chucVu);

        if (s.getHoTen().isEmpty()) loi = "Họ tên không được để trống";
        else if (s.getHoTen().length() > 100) loi = "Họ tên tối đa 100 ký tự";
        else if (!sdt.isEmpty() && !sdt.matches("0[0-9]{9}")) loi = "SĐT phải đúng 10 số và bắt đầu bằng 0";
        else if (chucVu.length() > 50) loi = "Chức vụ tối đa 50 ký tự";

        // --- chỉ khi thêm mới: tên đăng nhập + mật khẩu + nhập lại mật khẩu ---
        String matKhau = "";
        if (themMoi) {
            s.setTenDangNhap(giaTri(req.getParameter("tenDangNhap")));
            s.setVaiTro("LE_TAN");   // cố định, không đọc vai trò từ form
            String matKhauRaw = req.getParameter("matKhau");
            String xacNhanRaw = req.getParameter("xacNhanMatKhau");
            matKhau = (matKhauRaw == null) ? "" : matKhauRaw;   // không trim mật khẩu
            String xacNhan = (xacNhanRaw == null) ? "" : xacNhanRaw;

            if (loi == null) {
                int dai = s.getTenDangNhap().length();
                if (dai < 4 || dai > 50) loi = "Tên đăng nhập phải từ 4 đến 50 ký tự";
                else loi = kiemTraMatKhau(matKhau);
            }
            if (loi == null && !matKhau.equals(xacNhan)) {
                loi = "Mật khẩu nhập lại không khớp";
            }
            if (loi == null && userDao.tonTaiTenDangNhap(s.getTenDangNhap())) {
                loi = "Tên đăng nhập đã tồn tại";
            }
        }

        if (loi != null) {
            chuyenVeForm(req, resp, loi, s);
            return;
        }

        if (themMoi) {
            try {
                dao.them(s, matKhau);
            } catch (SQLIntegrityConstraintViolationException e) {
                // Dự phòng: hai người cùng tạo một tên cùng lúc thì UNIQUE trong DB chặn lại
                chuyenVeForm(req, resp, "Tên đăng nhập đã tồn tại", s);
                return;
            }
        } else {
            dao.sua(s);
        }
        resp.sendRedirect(req.getContextPath() + "/quanly/nhanvien");
    }

    // Trả về null nếu thành công, hoặc câu báo lỗi
    private String datLaiMatKhau(HttpServletRequest req, Staff s) throws SQLException {
        if (s == null) return "Nhân viên không tồn tại";
        if (!"LE_TAN".equals(s.getVaiTro())) return "Chỉ đặt lại mật khẩu cho tài khoản lễ tân";
        String raw = req.getParameter("matKhauMoi");
        String confirmRaw = req.getParameter("xacNhanMatKhauMoi");
        String matKhauMoi = (raw == null) ? "" : raw;
        String xacNhan = (confirmRaw == null) ? "" : confirmRaw;
        String loi = kiemTraMatKhau(matKhauMoi);
        if (loi != null) return loi + " (" + s.getTenDangNhap() + ")";
        if (!matKhauMoi.equals(xacNhan)) {
            return "Mật khẩu nhập lại không khớp (" + s.getTenDangNhap() + ")";
        }
        dao.datLaiMatKhau(s.getTaiKhoanId(), matKhauMoi);
        return null;
    }

    private String doiTrangThai(HttpServletRequest req, Staff s) throws SQLException {
        if (s == null) return "Nhân viên không tồn tại";
        String moi = giaTri(req.getParameter("trangThai"));
        if (!"HOAT_DONG".equals(moi) && !"KHOA".equals(moi)) return "Trạng thái không hợp lệ";
        // Quản lý không được tự khóa chính mình
        if ("KHOA".equals(moi) && s.getTaiKhoanId() == idNguoiDung(req)) {
            return "Bạn không thể tự khóa tài khoản của chính mình";
        }
        dao.doiTrangThaiTaiKhoan(s.getTaiKhoanId(), moi);
        return null;
    }

    // Mật khẩu từ 6 ký tự; tối đa 72 vì BCrypt chỉ dùng 72 ký tự đầu
    private String kiemTraMatKhau(String matKhau) {
        if (matKhau.length() < 6) return "Mật khẩu phải có ít nhất 6 ký tự";
        if (matKhau.length() > 72) return "Mật khẩu tối đa 72 ký tự";
        return null;
    }

    // id tài khoản của người đang đăng nhập (lấy từ session)
    private int idNguoiDung(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        User u = (session == null) ? null : (User) session.getAttribute("user");
        return (u == null) ? 0 : u.getId();
    }

    private String giaTri(String s) {
        return (s == null) ? "" : s.trim();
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
        req.setAttribute("dsNhanVien", dao.layTatCa());
        req.getRequestDispatcher("/WEB-INF/views/quanly/nhanvien.jsp").forward(req, resp);
    }

    private void hienForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/quanly/nhanvien-form.jsp").forward(req, resp);
    }

    private void chuyenVeForm(HttpServletRequest req, HttpServletResponse resp, String loi, Staff s)
            throws ServletException, IOException {
        req.setAttribute("loi", loi);
        req.setAttribute("nhanVien", s);   // giữ lại chữ người dùng đã nhập (trừ mật khẩu)
        hienForm(req, resp);
    }
}
