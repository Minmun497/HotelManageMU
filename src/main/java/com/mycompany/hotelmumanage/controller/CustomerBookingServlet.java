package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.CustomerDAO;
import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.dao.RoomTypeDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Customer;
import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.model.RoomType;
import com.mycompany.hotelmumanage.model.User;
import com.mycompany.hotelmumanage.util.GioQuyDinh;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@WebServlet("/khach/datphong")
public class CustomerBookingServlet extends HttpServlet {

    private final CustomerDAO customerDao = new CustomerDAO();
    private final BookingDAO bookingDao = new BookingDAO();
    private final RoomDAO roomDao = new RoomDAO();
    private final RoomTypeDAO roomTypeDao = new RoomTypeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        HttpSession session = req.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            // Dù có ?action=dat hay không đều render donkhach.jsp;
            // nếu có ?action=dat thì donkhach.jsp tự mở modal trên nền mờ.
            hienDanhSach(req, resp, user);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        HttpSession session = req.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if (!"huy".equals(action) && !"dat".equals(action)) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        try {
            Customer k = customerDao.layTheoTaiKhoanId(user.getId());
            if (k == null) {
                req.setAttribute("loi", "Tài khoản chưa có hồ sơ khách hàng, vui lòng liên hệ lễ tân");
                req.setAttribute("dsDatPhong", Collections.emptyList());
                req.setAttribute("dsLoaiPhong", layDsLoaiPhongQuaDem());
                req.getRequestDispatcher("/WEB-INF/views/khachhang/donkhach.jsp").forward(req, resp);
                return;
            }

            if ("dat".equals(action)) {
                xuLyDatPhong(req, resp, user, k);
                return;
            }

            int id = soNguyen(req.getParameter("id"), 0);
            if (!bookingDao.huyDonCuaKhach(id, k.getId())) {
                req.setAttribute("loi", "Không thể hủy đơn này (đơn không tồn tại, không phải của bạn hoặc đã được xử lý)");
                req.setAttribute("dsDatPhong", bookingDao.timTheoKhach(k.getId()));
                req.setAttribute("dsLoaiPhong", layDsLoaiPhongQuaDem());
                req.getRequestDispatcher("/WEB-INF/views/khachhang/donkhach.jsp").forward(req, resp);
                return;
            }

            resp.sendRedirect(req.getContextPath() + "/khach/datphong");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void xuLyDatPhong(HttpServletRequest req, HttpServletResponse resp, User user, Customer k)
            throws SQLException, ServletException, IOException {
        int loaiPhongId = soNguyen(req.getParameter("loaiPhongId"), 0);
        String ngayDenStr = req.getParameter("ngayDen");
        String ngayDiStr = req.getParameter("ngayDi");
        String ngayDenNhap = (ngayDenStr == null) ? "" : ngayDenStr.trim();
        String ngayDiNhap = (ngayDiStr == null) ? "" : ngayDiStr.trim();

        List<RoomType> dsLoaiPhong = layDsLoaiPhongQuaDem();
        if (!loaiPhongHopLe(loaiPhongId, dsLoaiPhong)) {
            baoLoiDatPhong(req, resp, k, "Loại phòng không hợp lệ", dsLoaiPhong, loaiPhongId, ngayDenNhap, ngayDiNhap);
            return;
        }

        LocalDate den;
        try {
            den = LocalDate.parse(ngayDenNhap);
        } catch (DateTimeParseException e) {
            baoLoiDatPhong(req, resp, k, "Ngày đến không hợp lệ", dsLoaiPhong, loaiPhongId, ngayDenNhap, ngayDiNhap);
            return;
        }
        if (den.isBefore(LocalDate.now())) {
            baoLoiDatPhong(req, resp, k, "Ngày đến không được trước hôm nay", dsLoaiPhong, loaiPhongId, ngayDenNhap, ngayDiNhap);
            return;
        }

        LocalDate di;
        try {
            di = LocalDate.parse(ngayDiNhap);
        } catch (DateTimeParseException e) {
            baoLoiDatPhong(req, resp, k, "Ngày đi không hợp lệ", dsLoaiPhong, loaiPhongId, ngayDenNhap, ngayDiNhap);
            return;
        }
        if (!di.isAfter(den)) {
            baoLoiDatPhong(req, resp, k, "Ngày đi phải sau ngày đến (tối thiểu 1 đêm)", dsLoaiPhong, loaiPhongId, ngayDenNhap, ngayDiNhap);
            return;
        }

        if (bookingDao.demDonChoXacNhan(k.getId()) >= 3) {
            baoLoiDatPhong(req, resp, k,
                    "Bạn đang có tối đa 3 đơn chờ xác nhận, vui lòng chờ lễ tân xử lý hoặc hủy bớt",
                    dsLoaiPhong, loaiPhongId, ngayDenNhap, ngayDiNhap);
            return;
        }

        LocalDateTime denLuc = den.atTime(GioQuyDinh.GIO_NHAN, 0);
        LocalDateTime diLuc = di.atTime(GioQuyDinh.GIO_TRA, 0);
        List<Room> dsPhongTrong = roomDao.timPhongTrong(denLuc, diLuc, loaiPhongId);
        if (dsPhongTrong.isEmpty()) {
            baoLoiDatPhong(req, resp, k,
                    "Không còn phòng trống loại này trong khoảng ngày đã chọn",
                    dsLoaiPhong, loaiPhongId, ngayDenNhap, ngayDiNhap);
            return;
        }

        for (Room phong : dsPhongTrong) {
            Booking booking = new Booking();
            booking.setKhachHangId(k.getId());
            booking.setPhongId(phong.getId());
            booking.setNgayDen(denLuc);
            booking.setNgayDi(diLuc);
            booking.setTienCoc(0);
            booking.setNguon("KHACH");
            if (bookingDao.taoDatPhong(booking, user.getId())) {
                resp.sendRedirect(req.getContextPath() + "/khach/datphong?dat=ok");
                return;
            }
        }

        baoLoiDatPhong(req, resp, k, "Phòng vừa có người đặt, vui lòng thử lại", dsLoaiPhong, loaiPhongId, ngayDenNhap, ngayDiNhap);
    }

    private List<RoomType> layDsLoaiPhongQuaDem() throws SQLException {
        List<RoomType> ketQua = new ArrayList<>();
        for (RoomType loai : roomTypeDao.layTatCa()) {
            if ("QUA_DEM".equals(loai.getHinhThuc())) {
                ketQua.add(loai);
            }
        }
        return ketQua;
    }

    private boolean loaiPhongHopLe(int loaiPhongId, List<RoomType> dsLoaiPhong) {
        if (loaiPhongId <= 0) return false;
        for (RoomType loai : dsLoaiPhong) {
            if (loai.getId() == loaiPhongId) return true;
        }
        return false;
    }

    private void baoLoiDatPhong(HttpServletRequest req, HttpServletResponse resp, Customer k, String loi,
            List<RoomType> dsLoaiPhong, int loaiChon, String ngayDenNhap, String ngayDiNhap)
            throws SQLException, ServletException, IOException {
        req.setAttribute("loi", loi);
        req.setAttribute("ngayDenNhap", ngayDenNhap);
        req.setAttribute("ngayDiNhap", ngayDiNhap);
        req.setAttribute("loaiChon", loaiChon);
        req.setAttribute("dsLoaiPhong", dsLoaiPhong);
        req.setAttribute("dsDatPhong", bookingDao.timTheoKhach(k.getId()));
        req.getRequestDispatcher("/WEB-INF/views/khachhang/donkhach.jsp").forward(req, resp);
    }

    private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp, User user)
            throws SQLException, ServletException, IOException {
        Customer k = customerDao.layTheoTaiKhoanId(user.getId());
        if (k == null) {
            req.setAttribute("loi", "Tài khoản chưa có hồ sơ khách hàng, vui lòng liên hệ lễ tân");
            req.setAttribute("dsDatPhong", Collections.emptyList());
        } else {
            req.setAttribute("dsDatPhong", bookingDao.timTheoKhach(k.getId()));
        }
        req.setAttribute("dsLoaiPhong", layDsLoaiPhongQuaDem());
        req.getRequestDispatcher("/WEB-INF/views/khachhang/donkhach.jsp").forward(req, resp);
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
