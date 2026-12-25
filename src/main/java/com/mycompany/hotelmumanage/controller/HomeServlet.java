package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.ReportDAO;
import com.mycompany.hotelmumanage.model.RevenueRow;
import com.mycompany.hotelmumanage.model.User;
import com.mycompany.hotelmumanage.util.DBConnection;
import com.mycompany.hotelmumanage.util.RevenueUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet({"/home", "/quanly/home", "/letan/home", "/khach/home"})
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int phongTrong = 0;
        int dangLuuTru = 0;
        int dangDonDep = 0;
        int baoTri = 0;
        int datPhongChoXacNhan = 0;
        int checkInHomNay = 0;
        int checkOutHomNay = 0;
        int giaHanChoXacNhan = 0;
        BigDecimal doanhThuHomNay = BigDecimal.ZERO;
        List dsDatPhongGanDay = new ArrayList();

        try (Connection conn = DBConnection.getConnection()) {
            // 1. Thống kê số lượng phòng theo từng trạng thái
            String sqlPhong = "SELECT trang_thai, COUNT(*) AS so_luong FROM phong GROUP BY trang_thai";
            try (PreparedStatement ps = conn.prepareStatement(sqlPhong);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String trangThai = rs.getString("trang_thai");
                    int soLuong = rs.getInt("so_luong");
                    if ("TRONG".equals(trangThai)) {
                        phongTrong = soLuong;
                    } else if ("DANG_O".equals(trangThai)) {
                        dangLuuTru = soLuong;
                    } else if ("DANG_DON_DEP".equals(trangThai)) {
                        dangDonDep = soLuong;
                    } else if ("BAO_TRI".equals(trangThai)) {
                        baoTri = soLuong;
                    }
                }
            }

            // 2. Đặt phòng chờ xác nhận
            String sqlChoXacNhan = "SELECT COUNT(*) FROM dat_phong WHERE trang_thai = 'CHO_XAC_NHAN'";
            try (PreparedStatement ps = conn.prepareStatement(sqlChoXacNhan);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    datPhongChoXacNhan = rs.getInt(1);
                }
            }

            // 3. Khách check-in hôm nay
            String sqlCheckIn = "SELECT COUNT(*) FROM dat_phong "
                    + "WHERE DATE(ngay_den) = CURDATE() "
                    + "AND trang_thai IN ('CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DA_NHAN_PHONG')";
            try (PreparedStatement ps = conn.prepareStatement(sqlCheckIn);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    checkInHomNay = rs.getInt(1);
                }
            }

            // 4. Khách check-out hôm nay
            String sqlCheckOut = "SELECT COUNT(*) FROM dat_phong "
                    + "WHERE DATE(ngay_di) = CURDATE() "
                    + "AND trang_thai IN ('DA_NHAN_PHONG', 'DA_TRA_PHONG')";
            try (PreparedStatement ps = conn.prepareStatement(sqlCheckOut);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    checkOutHomNay = rs.getInt(1);
                }
            }

            // 5. Yêu cầu gia hạn chờ xác nhận
            String sqlGiaHan = "SELECT COUNT(*) FROM gia_han WHERE trang_thai = 'CHO_XAC_NHAN'";
            try (PreparedStatement ps = conn.prepareStatement(sqlGiaHan);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    giaHanChoXacNhan = rs.getInt(1);
                }
            }

            // 7. Danh sách 8 đơn đặt phòng gần nhất
            String sqlGanDay = "SELECT dp.id, kh.ho_ten, kh.sdt, p.so_phong, lp.ten_loai, "
                    + "dp.ngay_den, dp.ngay_di, dp.trang_thai, dp.nguon "
                    + "FROM dat_phong dp "
                    + "JOIN khach_hang kh ON dp.khach_hang_id = kh.id "
                    + "JOIN phong p ON dp.phong_id = p.id "
                    + "JOIN loai_phong lp ON p.loai_phong_id = lp.id "
                    + "ORDER BY dp.id DESC LIMIT 8";
            try (PreparedStatement ps = conn.prepareStatement(sqlGanDay);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map item = new HashMap();
                    item.put("id", rs.getInt("id"));
                    item.put("hoTen", rs.getString("ho_ten"));
                    item.put("sdt", rs.getString("sdt"));
                    item.put("soPhong", rs.getString("so_phong"));
                    item.put("tenLoai", rs.getString("ten_loai"));
                    item.put("ngayDen", rs.getTimestamp("ngay_den"));
                    item.put("ngayDi", rs.getTimestamp("ngay_di"));
                    item.put("trangThai", rs.getString("trang_thai"));
                    item.put("nguon", rs.getString("nguon"));
                    dsDatPhongGanDay.add(item);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("loiDashboard", "Không thể tải đầy đủ dữ liệu thống kê: " + e.getMessage());
        }

        // 6. Doanh thu & thống kê đồng bộ với DashboardServlet / Báo cáo
        try {
            ReportDAO reportDao = new ReportDAO();
            LocalDate homNay = LocalDate.now();
            List<RevenueRow> dsHoaDonHomNay = reportDao.layDoanhThuTungHoaDon(homNay, homNay);
            long giaTriDoanhThu = RevenueUtil.tong(dsHoaDonHomNay).getDoanhThu();
            doanhThuHomNay = BigDecimal.valueOf(giaTriDoanhThu);

            req.setAttribute("homNay", homNay.format(DateTimeFormatter.ofPattern("dd/MM/yyyy")));
            req.setAttribute("chiTietDoanhThu", RevenueUtil.tong(dsHoaDonHomNay));
            req.setAttribute("phongO", reportDao.demPhong("QUA_DEM"));
            req.setAttribute("phongHop", reportDao.demPhong("THEO_GIO"));
            req.setAttribute("soCheckIn", reportDao.demCheckIn(homNay));
            req.setAttribute("soCheckOut", reportDao.demCheckOut(homNay));
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        req.setAttribute("phongTrong", phongTrong);
        req.setAttribute("dangLuuTru", dangLuuTru);
        req.setAttribute("dangDonDep", dangDonDep);
        req.setAttribute("baoTri", baoTri);
        req.setAttribute("datPhongChoXacNhan", datPhongChoXacNhan);
        req.setAttribute("checkInHomNay", checkInHomNay);
        req.setAttribute("checkOutHomNay", checkOutHomNay);
        req.setAttribute("giaHanChoXacNhan", giaHanChoXacNhan);
        req.setAttribute("doanhThuHomNay", doanhThuHomNay);
        req.setAttribute("dsDatPhongGanDay", dsDatPhongGanDay);

        req.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(req, resp);
    }
}
