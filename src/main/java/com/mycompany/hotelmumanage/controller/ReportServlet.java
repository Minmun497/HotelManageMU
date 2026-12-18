package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.ReportDAO;
import com.mycompany.hotelmumanage.model.RevenueRow;
import com.mycompany.hotelmumanage.util.RevenueUtil;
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

// /quanly/* đã được AuthFilter bảo vệ: chỉ vai trò QUAN_LY vào được.
// Chỉ ĐỌC dữ liệu, bộ lọc dùng form GET nên không có doPost.
@WebServlet("/quanly/baocao")
public class ReportServlet extends HttpServlet {

    private final ReportDAO dao = new ReportDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String tuRaw = req.getParameter("tuNgay");
            String denRaw = req.getParameter("denNgay");
            LocalDate tuNgay = null;
            LocalDate denNgay = null;
            String loi = null;

            if (tuRaw == null && denRaw == null) {
                // Mở trang lần đầu: mặc định từ ngày 1 của tháng này đến hôm nay
                denNgay = LocalDate.now();
                tuNgay = denNgay.withDayOfMonth(1);
            } else {
                String tuStr = (tuRaw == null) ? "" : tuRaw.trim();
                String denStr = (denRaw == null) ? "" : denRaw.trim();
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
                // Giữ lại chữ người dùng đã nhập để hiện lại trong ô lọc
                req.setAttribute("tuNgay", tuStr);
                req.setAttribute("denNgay", denStr);
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
                req.setAttribute("coKetQua", false);
                req.getRequestDispatcher("/WEB-INF/views/quanly/baocao.jsp").forward(req, resp);
                return;
            }

            // Lấy từng hóa đơn một lần, rồi gộp theo ngày và theo tháng
            List<RevenueRow> tungHoaDon = dao.layDoanhThuTungHoaDon(tuNgay, denNgay);
            List<RevenueRow> theoNgay = RevenueUtil.gomTheoNgay(tungHoaDon);

            req.setAttribute("tuNgay", tuNgay.toString());
            req.setAttribute("denNgay", denNgay.toString());
            req.setAttribute("coKetQua", true);
            req.setAttribute("doanhThuNgay", theoNgay);
            req.setAttribute("doanhThuThang", RevenueUtil.gomTheoThang(tungHoaDon));
            req.setAttribute("tongDoanhThu", RevenueUtil.tong(theoNgay));
            req.setAttribute("khach", dao.thongKeKhach(tuNgay, denNgay));
            req.setAttribute("hieuSuat", dao.hieuSuatPhong(tuNgay, denNgay, LocalDate.now()));
            req.getRequestDispatcher("/WEB-INF/views/quanly/baocao.jsp").forward(req, resp);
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
