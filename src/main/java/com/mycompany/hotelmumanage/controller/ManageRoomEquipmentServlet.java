package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.EquipmentDAO;
import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.dao.RoomEquipmentDAO;
import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.model.RoomEquipment;
import com.mycompany.hotelmumanage.util.CsrfUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

@WebServlet("/quanly/phongthietbi")
public class ManageRoomEquipmentServlet extends HttpServlet {

    private static final List<String> TINH_TRANG = List.of("TOT", "HONG", "DANG_SUA");
    private final RoomEquipmentDAO dao = new RoomEquipmentDAO();
    private final EquipmentDAO thietBiDao = new EquipmentDAO();
    private final RoomDAO phongDao = new RoomDAO();   // chỉ GỌI layTheoId, không sửa RoomDAO

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            Room phong = layPhong(req);
            if (phong == null) {
                req.setAttribute("loi", "Phòng không tồn tại");
                req.getRequestDispatcher("/WEB-INF/views/quanly/phongthietbi.jsp").forward(req, resp);
                return;
            }
            hienTrang(req, resp, phong);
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
            Room phong = layPhong(req);
            if (phong == null) {
                req.setAttribute("loi", "Phòng không tồn tại");
                req.getRequestDispatcher("/WEB-INF/views/quanly/phongthietbi.jsp").forward(req, resp);
                return;
            }

            String action = req.getParameter("action");
            String loi = null;
            if ("them".equals(action)) {
                loi = them(req, phong.getId());
            } else if ("sua".equals(action)) {
                loi = sua(req, phong.getId());
            } else if ("xoa".equals(action)) {
                loi = xoa(req, phong.getId());
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
                hienTrang(req, resp, phong);
                return;
            }
            resp.sendRedirect(req.getContextPath() + "/quanly/phongthietbi?phongId=" + phong.getId());
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // Thêm thiết bị vào phòng. Trả về null nếu thành công, hoặc câu báo lỗi
    private String them(HttpServletRequest req, int phongId) throws SQLException {
        String soLuongRaw = req.getParameter("soLuong");
        String tinhTrangRaw = req.getParameter("tinhTrang");
        String ghiChuRaw = req.getParameter("ghiChu");
        int thietBiId = soNguyen(req.getParameter("thietBiId"), 0);
        int soLuong = soNguyen(soLuongRaw, 0);
        String tinhTrang = (tinhTrangRaw == null) ? "" : tinhTrangRaw.trim();
        String ghiChu = (ghiChuRaw == null) ? "" : ghiChuRaw.trim();

        // Giữ lại những gì người dùng đã nhập, để hiện lại khi có lỗi
        req.setAttribute("thietBiIdNhap", thietBiId);
        req.setAttribute("soLuongNhap", soLuongRaw);
        req.setAttribute("tinhTrangNhap", tinhTrang);
        req.setAttribute("ghiChuNhap", ghiChuRaw);

        if (thietBiId <= 0 || thietBiDao.layTheoId(thietBiId) == null) return "Vui lòng chọn thiết bị";
        String loi = kiemTra(soLuong, tinhTrang, ghiChu);
        if (loi != null) return loi;
        if (dao.daCoTrongPhong(phongId, thietBiId)) return "Thiết bị đã có trong phòng";

        RoomEquipment r = new RoomEquipment();
        r.setPhongId(phongId);
        r.setThietBiId(thietBiId);
        r.setSoLuong(soLuong);
        r.setTinhTrang(tinhTrang);
        r.setGhiChu(ghiChu.isEmpty() ? null : ghiChu);
        try {
            dao.them(r);
        } catch (SQLIntegrityConstraintViolationException e) {
            // Dự phòng: 2 người cùng thêm một lúc thì UNIQUE trong DB chặn lại
            return "Thiết bị đã có trong phòng";
        }
        return null;
    }

    // Sửa số lượng / tình trạng / ghi chú của một dòng gán
    private String sua(HttpServletRequest req, int phongId) throws SQLException {
        int id = soNguyen(req.getParameter("id"), 0);
        RoomEquipment r = (id > 0) ? dao.layTheoId(id) : null;
        // Dòng phải tồn tại VÀ thuộc đúng phòng đang xem
        if (r == null || r.getPhongId() != phongId) return "Thiết bị trong phòng không tồn tại";

        String tinhTrangRaw = req.getParameter("tinhTrang");
        String ghiChuRaw = req.getParameter("ghiChu");
        int soLuong = soNguyen(req.getParameter("soLuong"), 0);
        String tinhTrang = (tinhTrangRaw == null) ? "" : tinhTrangRaw.trim();
        String ghiChu = (ghiChuRaw == null) ? "" : ghiChuRaw.trim();

        String loi = kiemTra(soLuong, tinhTrang, ghiChu);
        if (loi != null) return loi + " (" + r.getTenThietBi() + ")";

        r.setSoLuong(soLuong);
        r.setTinhTrang(tinhTrang);
        r.setGhiChu(ghiChu.isEmpty() ? null : ghiChu);
        dao.sua(r);
        return null;
    }

    // Gỡ thiết bị khỏi phòng
    private String xoa(HttpServletRequest req, int phongId) throws SQLException {
        int id = soNguyen(req.getParameter("id"), 0);
        RoomEquipment r = (id > 0) ? dao.layTheoId(id) : null;
        if (r == null || r.getPhongId() != phongId) return "Thiết bị trong phòng không tồn tại";
        dao.xoa(id);
        return null;
    }

    // Kiểm tra chung cho thêm và sửa
    private String kiemTra(int soLuong, String tinhTrang, String ghiChu) {
        if (soLuong < 1) return "Số lượng phải là số nguyên từ 1 trở lên";
        if (!TINH_TRANG.contains(tinhTrang)) return "Tình trạng không hợp lệ";
        if (ghiChu.length() > 255) return "Ghi chú tối đa 255 ký tự";
        return null;
    }

    // Đọc phongId trên URL/form; sai hoặc không có phòng thì trả về null
    private Room layPhong(HttpServletRequest req) throws SQLException {
        int phongId = soNguyen(req.getParameter("phongId"), 0);
        return (phongId > 0) ? phongDao.layTheoId(phongId) : null;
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

    private void hienTrang(HttpServletRequest req, HttpServletResponse resp, Room phong)
            throws SQLException, ServletException, IOException {
        req.setAttribute("phong", phong);
        req.setAttribute("dsThietBiPhong", dao.layTheoPhong(phong.getId()));
        req.setAttribute("dsThietBi", thietBiDao.layTatCa());   // cho ô chọn thiết bị khi thêm
        req.getRequestDispatcher("/WEB-INF/views/quanly/phongthietbi.jsp").forward(req, resp);
    }
}