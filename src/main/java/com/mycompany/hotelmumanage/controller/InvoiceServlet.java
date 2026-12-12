package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.InvoiceDAO;
import com.mycompany.hotelmumanage.dao.ServiceUsageDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Invoice;
import com.mycompany.hotelmumanage.model.RoomStay;
import com.mycompany.hotelmumanage.model.ServiceUsage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet({"/quanly/hoadon", "/letan/hoadon"})
public class InvoiceServlet extends HttpServlet {

    private static final List<String> PHUONG_THUC = List.of("TIEN_MAT", "CHUYEN_KHOAN");

    private final BookingDAO bookingDao = new BookingDAO();
    private final InvoiceDAO invoiceDao = new InvoiceDAO();
    private final ServiceUsageDAO usageDao = new ServiceUsageDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
            if (!chuanBi(req, datPhongId)) {
                resp.sendRedirect(danhSachUrl(req));
                return;
            }
            hienTrang(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
            if (!chuanBi(req, datPhongId)) {
                resp.sendRedirect(danhSachUrl(req));
                return;
            }
            long tong = (Long) req.getAttribute("tong");
            Invoice hoaDon = (Invoice) req.getAttribute("hoaDon");
            String action = req.getParameter("action");
            String loi = null;

            if ("giamgia".equals(action)) {
                String s = req.getParameter("giamGia");
                try {
                    long giamGia = Long.parseLong(s == null ? "" : s.trim());
                    if (giamGia < 0 || giamGia > tong) {
                        loi = "Giảm giá phải từ 0 đến " + tong;
                    } else if (!invoiceDao.capNhatGiamGia(hoaDon.getId(), giamGia)) {
                        loi = "Hóa đơn đã thanh toán, không sửa được giảm giá";
                    }
                } catch (NumberFormatException e) {
                    loi = "Giảm giá phải là số";
                }
                if (loi != null) req.setAttribute("giamGiaNhap", s);
            } else if ("thanhtoan".equals(action)) {
                String pt = req.getParameter("phuongThuc");
                if (pt == null || !PHUONG_THUC.contains(pt)) {
                    loi = "Vui lòng chọn phương thức thanh toán";
                } else if (!invoiceDao.thanhToan(hoaDon.getId(), pt, tong)) {
                    loi = "Hóa đơn này đã được thanh toán";
                }
            } else {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
                hienTrang(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + req.getServletPath() + "?datPhongId=" + datPhongId + "&ok=1");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // Nạp đặt phòng, hóa đơn, các dòng tiền và tổng. Trả false nếu đặt phòng không tồn tại hoặc chưa trả phòng.
    private boolean chuanBi(HttpServletRequest req, int datPhongId) throws SQLException {
        Booking booking = bookingDao.layTheoId(datPhongId);
        if (booking == null || !"DA_TRA_PHONG".equals(booking.getTrangThai())) {
            return false;
        }

        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        req.setAttribute("danhSachUrl", danhSachUrl(req));
        napDuLieuHoaDon(req, booking, invoiceDao, usageDao);
        return true;
    }

    // Dùng chung trong package controller để tính tiền và nạp attribute hóa đơn cho JSP.
    static void napDuLieuHoaDon(HttpServletRequest req, Booking booking,
            InvoiceDAO invoiceDao, ServiceUsageDAO usageDao) throws SQLException {
        int datPhongId = booking.getId();
        invoiceDao.taoNeuChuaCo(datPhongId);
        Invoice hoaDon = invoiceDao.layTheoDatPhong(datPhongId);
        List<RoomStay> doanO = invoiceDao.layDoanO(datPhongId);
        List<ServiceUsage> dsDichVu = usageDao.layTheoDatPhong(datPhongId);

        long tienPhong = 0;
        for (RoomStay r : doanO) tienPhong += r.getThanhTien();
        long tienDichVu = 0;
        for (ServiceUsage u : dsDichVu) tienDichVu += u.getThanhTien();
        long tong = (hoaDon.isDaThanhToan() && hoaDon.getTongTien() != null)
                ? hoaDon.getTongTien()
                : tienPhong + tienDichVu;

        req.setAttribute("booking", booking);
        req.setAttribute("hoaDon", hoaDon);
        req.setAttribute("doanO", doanO);
        req.setAttribute("dsDichVu", dsDichVu);
        req.setAttribute("tienPhong", tienPhong);
        req.setAttribute("tienDichVu", tienDichVu);
        req.setAttribute("tong", tong);
        req.setAttribute("conLai", tong - hoaDon.getGiamGia() - booking.getTienCoc());
    }

    private void hienTrang(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/datphong/hoadon.jsp").forward(req, resp);
    }

    private String danhSachUrl(HttpServletRequest req) {
        return req.getContextPath() + req.getServletPath().replace("hoadon", "datphong");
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
}