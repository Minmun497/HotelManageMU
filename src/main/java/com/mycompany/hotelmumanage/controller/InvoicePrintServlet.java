package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.InvoiceDAO;
import com.mycompany.hotelmumanage.dao.ServiceUsageDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Invoice;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

// Trang in hóa đơn: chỉ cho hóa đơn ĐÃ THANH TOÁN. Chỉ ĐỌC dữ liệu.
// Dùng lại InvoiceServlet.napDuLieuHoaDon nên số tiền giống hệt trang hóa đơn có sẵn.
@WebServlet({"/quanly/inhoadon", "/letan/inhoadon"})
public class InvoicePrintServlet extends HttpServlet {

    private final BookingDAO bookingDao = new BookingDAO();
    private final InvoiceDAO invoiceDao = new InvoiceDAO();
    private final ServiceUsageDAO usageDao = new ServiceUsageDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String servletPath = req.getServletPath();
            req.setAttribute("base", req.getContextPath() + servletPath);
            req.setAttribute("hoaDonUrl", req.getContextPath() + servletPath.replace("inhoadon", "hoadon"));
            req.setAttribute("dsHoaDonUrl", req.getContextPath() + servletPath.replace("inhoadon", "dshoadon"));

            int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);

            // Kiểm tra bằng các hàm chỉ ĐỌC TRƯỚC. Không gọi taoNeuChuaCo khi chưa chắc có hóa đơn,
            // để trang in không bao giờ tự tạo hóa đơn mới.
            Invoice hoaDon = (datPhongId > 0) ? invoiceDao.layTheoDatPhong(datPhongId) : null;
            Booking booking = (hoaDon != null) ? bookingDao.layTheoId(datPhongId) : null;

            String loi = null;
            if (hoaDon == null || booking == null || !"DA_TRA_PHONG".equals(booking.getTrangThai())) {
                loi = "Không tìm thấy hóa đơn";
            } else if (!hoaDon.isDaThanhToan()) {
                loi = "Hóa đơn chưa thanh toán nên chưa in được";
            }

            if (loi != null) {
                req.setAttribute("loi", loi);   // JSP chỉ hiện lỗi và link quay lại
            } else {
                InvoiceServlet.napDuLieuHoaDon(req, booking, invoiceDao, usageDao);
            }
            req.getRequestDispatcher("/WEB-INF/views/inhoadon.jsp").forward(req, resp);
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
}
