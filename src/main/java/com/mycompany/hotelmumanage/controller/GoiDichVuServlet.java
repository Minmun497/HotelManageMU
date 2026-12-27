package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.ServiceDAO;
import com.mycompany.hotelmumanage.dao.ServiceUsageDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.ServiceUsage;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet({"/quanly/goidichvu", "/letan/goidichvu"})
public class GoiDichVuServlet extends HttpServlet {

    private final BookingDAO bookingDao = new BookingDAO();
    private final ServiceDAO serviceDao = new ServiceDAO();
    private final ServiceUsageDAO usageDao = new ServiceUsageDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            hienTrang(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String action = req.getParameter("action");
            int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
            String loi = null;

            if ("them".equals(action)) {
                int dichVuId = soNguyen(req.getParameter("dichVuId"), 0);
                int soLuong = soNguyen(req.getParameter("soLuong"), 0);
                String ghiChu = req.getParameter("ghiChu");
                ghiChu = (ghiChu == null || ghiChu.trim().isEmpty()) ? null : ghiChu.trim();

                if (dichVuId <= 0) {
                    loi = "Vui lòng chọn dịch vụ";
                } else if (soLuong < 1 || soLuong > 100) {
                    loi = "Số lượng phải từ 1 đến 100";
                } else if (ghiChu != null && ghiChu.length() > 255) {
                    loi = "Ghi chú tối đa 255 ký tự";
                } else if (!usageDao.them(datPhongId, dichVuId, soLuong, ghiChu)) {
                    loi = "Không thêm được: phòng không còn ở trạng thái đang ở hoặc dịch vụ đã ngừng bán";
                }
            } else if ("xoa".equals(action)) {
                if (!usageDao.xoa(soNguyen(req.getParameter("id"), 0), datPhongId)) {
                    loi = "Không xóa được dòng dịch vụ này";
                }
            } else {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
                req.setAttribute("dichVuChon", soNguyen(req.getParameter("dichVuId"), 0));
                req.setAttribute("soLuongNhap", req.getParameter("soLuong"));
                req.setAttribute("ghiChuNhap", req.getParameter("ghiChu"));
                hienTrang(req, resp);
                return;
            }
            resp.sendRedirect(req.getContextPath() + req.getServletPath() + "?datPhongId=" + datPhongId + "&ok=1");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void hienTrang(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        List<Booking> dsDangO = bookingDao.timKiem("DA_NHAN_PHONG");
        req.setAttribute("dsDangO", dsDangO);

        if (req.getAttribute("dichVuChon") == null) {
            int dvParam = soNguyen(req.getParameter("dichVuId"), 0);
            if (dvParam > 0) {
                req.setAttribute("dichVuChon", dvParam);
            }
        }

        String idStr = req.getParameter("datPhongId");
        if (idStr != null && !idStr.isEmpty()) {
            int id = soNguyen(idStr, 0);
            Booking chon = null;
            for (Booking b : dsDangO) {
                if (b.getId() == id) chon = b;
            }
            if (chon == null) {
                if (req.getAttribute("loi") == null) {
                    req.setAttribute("loi", "Phòng này hiện không có khách đang ở");
                }
            } else {
                List<ServiceUsage> ds = usageDao.layTheoDatPhong(id);
                long tong = 0;
                for (ServiceUsage u : ds) tong += u.getThanhTien();
                req.setAttribute("booking", chon);
                req.setAttribute("dsDichVu", serviceDao.layDangBan());
                req.setAttribute("dsSuDung", ds);
                req.setAttribute("tongDichVu", tong);
            }
        }
        req.getRequestDispatcher("/WEB-INF/views/datphong/goidichvu.jsp").forward(req, resp);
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
