package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.InvoiceListDAO;
import com.mycompany.hotelmumanage.model.InvoiceListItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

// Dùng chung cho Quản lý và Lễ tân (AuthFilter chặn theo prefix). Chỉ ĐỌC dữ liệu, bộ lọc dùng form GET.
@WebServlet({"/quanly/dshoadon", "/letan/dshoadon"})
public class InvoiceListServlet extends HttpServlet {

    private final InvoiceListDAO dao = new InvoiceListDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String servletPath = req.getServletPath();
            req.setAttribute("base", req.getContextPath() + servletPath);
            // Link sang trang hóa đơn có sẵn: /quanly/hoadon hoặc /letan/hoadon
            req.setAttribute("hoaDonUrl", req.getContextPath() + servletPath.replace("dshoadon", "hoadon"));

            String trangThaiRaw = req.getParameter("trangThai");
            String tuRaw = req.getParameter("tuNgay");
            String denRaw = req.getParameter("denNgay");
            String trangThai = (trangThaiRaw == null) ? "" : trangThaiRaw.trim();
            String tuStr = (tuRaw == null) ? "" : tuRaw.trim();
            String denStr = (denRaw == null) ? "" : denRaw.trim();

            // Giữ lại chữ người dùng đã nhập trong các ô lọc
            req.setAttribute("trangThai", trangThai);
            req.setAttribute("tuNgay", tuStr);
            req.setAttribute("denNgay", denStr);
            req.setAttribute("toiDa", InvoiceListDAO.TOI_DA);

            String loi = null;
            LocalDate tuNgay = null;
            LocalDate denNgay = null;

            if (!trangThai.isEmpty() && !"CHUA_THANH_TOAN".equals(trangThai) && !"DA_THANH_TOAN".equals(trangThai)) {
                loi = "Trạng thái không hợp lệ";
            } else if (!tuStr.isEmpty() || !denStr.isEmpty()) {
                // Lọc theo ngày: phải chọn đủ cả hai ngày (giống trang báo cáo)
                if (tuStr.isEmpty() || denStr.isEmpty()) {
                    loi = "Vui lòng chọn đủ từ ngày và đến ngày";
                } else {
                    tuNgay = docNgay(tuStr);
                    denNgay = docNgay(denStr);
                    if (tuNgay == null || denNgay == null) {
                        loi = "Ngày không hợp lệ (cần dạng năm-tháng-ngày, ví dụ 2026-12-31)";
                    } else if (tuNgay.isAfter(denNgay)) {
                        loi = "Từ ngày phải trước hoặc bằng đến ngày";
                    }
                }
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
            } else {
                List<InvoiceListItem> dsHoaDon = dao.layDanhSach(trangThai, tuNgay, denNgay);
                req.setAttribute("dsHoaDon", dsHoaDon);
                req.setAttribute("quaGioiHan", dsHoaDon.size() >= InvoiceListDAO.TOI_DA);
            }
            req.getRequestDispatcher("/WEB-INF/views/dshoadon.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    // Đọc ngày dạng yyyy-MM-dd. Sai dạng hoặc năm ngoài 2000..2100 thì trả về null.
    private LocalDate docNgay(String s) {
        try {
            LocalDate d = LocalDate.parse(s);
            if (d.getYear() < 2000 || d.getYear() > 2100) return null;
            return d;
        } catch (DateTimeParseException e) {
            return null;
        }
    }
}
