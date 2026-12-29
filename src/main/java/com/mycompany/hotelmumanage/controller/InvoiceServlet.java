package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.CompensationDAO;
import com.mycompany.hotelmumanage.dao.InvoiceDAO;
import com.mycompany.hotelmumanage.dao.ServiceUsageDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Compensation;
import com.mycompany.hotelmumanage.model.Invoice;
import com.mycompany.hotelmumanage.model.RoomStay;
import com.mycompany.hotelmumanage.model.ServiceUsage;
import com.mycompany.hotelmumanage.util.CsrfUtil;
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
    private static final CompensationDAO COMPENSATION_DAO = new CompensationDAO();

    private final BookingDAO bookingDao = new BookingDAO();
    private final InvoiceDAO invoiceDao = new InvoiceDAO();
    private final ServiceUsageDAO usageDao = new ServiceUsageDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String base = req.getContextPath() + req.getServletPath();
            req.setAttribute("base", base);
            req.setAttribute("danhSachDatPhongUrl", danhSachDatPhongUrl(req));
            req.setAttribute("kiemKeUrl", kiemKeUrl(req));

            int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
            if (datPhongId <= 0) {
                hienDanhSach(req, resp);
                return;
            }

            if (!chuanBi(req, datPhongId)) {
                resp.sendRedirect(base + "?loi=khongtimthay");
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
        if (!CsrfUtil.hopLe(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF token không hợp lệ");
            return;
        }
        try {
            String base = req.getContextPath() + req.getServletPath();
            req.setAttribute("base", base);
            req.setAttribute("danhSachDatPhongUrl", danhSachDatPhongUrl(req));
            req.setAttribute("kiemKeUrl", kiemKeUrl(req));

            int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
            if (!chuanBi(req, datPhongId)) {
                resp.sendRedirect(base);
                return;
            }
            long tong = (Long) req.getAttribute("tong");
            long tienPhong = (Long) req.getAttribute("tienPhong");
            long tienDichVu = (Long) req.getAttribute("tienDichVu");
            long giamGiaToiDa = tienPhong + tienDichVu;
            Invoice hoaDon = (Invoice) req.getAttribute("hoaDon");
            String action = req.getParameter("action");
            String loi = null;

            if ("giamgia".equals(action)) {
                String s = req.getParameter("giamGia");
                try {
                    long giamGia = Long.parseLong(s == null ? "" : s.trim());
                    if (giamGia < 0 || giamGia > giamGiaToiDa) {
                        loi = "Giảm giá phải từ 0 đến " + giamGiaToiDa + " (không gồm tiền đền bù)";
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
            resp.sendRedirect(base + "?datPhongId=" + datPhongId + "&ok=1");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        String tuKhoa = req.getParameter("tuKhoa");
        String trangThai = req.getParameter("trangThai");

        List<Invoice> dsHoaDon = invoiceDao.layDanhSach(tuKhoa, trangThai);
        int soChuaThanhToan = 0;
        int soDaThanhToan = 0;
        long tongDaThu = 0;

        for (Invoice h : dsHoaDon) {
            if (h.isDaThanhToan()) {
                soDaThanhToan++;
                long thucThu = Math.max(0, h.getTongHienThi() - h.getGiamGia());
                tongDaThu += thucThu;
            } else {
                soChuaThanhToan++;
            }
        }

        if ("khongtimthay".equals(req.getParameter("loi"))) {
            req.setAttribute("loi", "Không tìm thấy hóa đơn hoặc đặt phòng chưa trả phòng.");
        }

        req.setAttribute("tuKhoa", tuKhoa == null ? "" : tuKhoa.trim());
        req.setAttribute("trangThai", trangThai == null ? "" : trangThai.trim());
        req.setAttribute("dsHoaDon", dsHoaDon);
        req.setAttribute("soChuaThanhToan", soChuaThanhToan);
        req.setAttribute("soDaThanhToan", soDaThanhToan);
        req.setAttribute("tongDaThu", tongDaThu);
        hienTrang(req, resp);
    }

    // Nạp đặt phòng, hóa đơn, các dòng tiền và tổng. Trả false nếu đặt phòng không tồn tại hoặc chưa trả phòng.
    private boolean chuanBi(HttpServletRequest req, int datPhongId) throws SQLException {
        Booking booking = bookingDao.layTheoId(datPhongId);
        if (booking == null || !"DA_TRA_PHONG".equals(booking.getTrangThai())) {
            return false;
        }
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
        List<Compensation> dsDenBu = COMPENSATION_DAO.layTheoDatPhong(datPhongId);

        long tienPhong = 0;
        for (RoomStay r : doanO) tienPhong += r.getThanhTien();
        long tienDichVu = 0;
        for (ServiceUsage u : dsDichVu) tienDichVu += u.getThanhTien();
        long tienDenBu = 0;
        for (Compensation db : dsDenBu) tienDenBu += db.getThanhTien();
        long tong = (hoaDon.isDaThanhToan() && hoaDon.getTongTien() != null)
                ? hoaDon.getTongTien()
                : tienPhong + tienDichVu + tienDenBu;

        req.setAttribute("booking", booking);
        req.setAttribute("hoaDon", hoaDon);
        req.setAttribute("doanO", doanO);
        req.setAttribute("dsDichVu", dsDichVu);
        req.setAttribute("dsDenBu", dsDenBu);
        req.setAttribute("tienPhong", tienPhong);
        req.setAttribute("tienDichVu", tienDichVu);
        req.setAttribute("tienDenBu", tienDenBu);
        req.setAttribute("tong", tong);
        req.setAttribute("conLai", tong - hoaDon.getGiamGia() - booking.getTienCoc());
    }

    private void hienTrang(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/datphong/hoadon.jsp").forward(req, resp);
    }

    private String danhSachDatPhongUrl(HttpServletRequest req) {
        return req.getContextPath() + req.getServletPath().replace("hoadon", "datphong");
    }

    private String kiemKeUrl(HttpServletRequest req) {
        return req.getContextPath() + req.getServletPath().replace("hoadon", "kiemke");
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
