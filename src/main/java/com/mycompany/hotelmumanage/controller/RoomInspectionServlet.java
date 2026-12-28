package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.BookingDAO;
import com.mycompany.hotelmumanage.dao.CompensationDAO;
import com.mycompany.hotelmumanage.dao.InvoiceDAO;
import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.dao.RoomEquipmentDAO;
import com.mycompany.hotelmumanage.model.Booking;
import com.mycompany.hotelmumanage.model.Compensation;
import com.mycompany.hotelmumanage.model.Invoice;
import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.model.RoomEquipment;
import com.mycompany.hotelmumanage.util.CsrfUtil;
import com.mycompany.hotelmumanage.util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@WebServlet({"/quanly/kiemke", "/letan/kiemke"})
public class RoomInspectionServlet extends HttpServlet {

    private static final List<String> TINH_TRANG = List.of("TOT", "HONG", "DANG_SUA");
    private static final List<String> TINH_TRANG_DEN_BU = List.of("HONG", "MAT", "DANG_SUA");
    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private final BookingDAO bookingDao = new BookingDAO();
    private final RoomDAO roomDao = new RoomDAO();
    private final RoomEquipmentDAO roomEquipmentDao = new RoomEquipmentDAO();
    private final CompensationDAO compensationDao = new CompensationDAO();
    private final InvoiceDAO invoiceDao = new InvoiceDAO();

    public static class DonKiemKe {
        private int id;
        private String hoTen;
        private String sdt;
        private String soPhong;
        private String ngayDenHienThi;
        private String ngayDiHienThi;
        private String trangThai;
        private String trangThaiPhong;
        private int soSuCo;
        private long tongDenBu;

        public int getId() { return id; }
        public void setId(int id) { this.id = id; }
        public String getHoTen() { return hoTen; }
        public void setHoTen(String hoTen) { this.hoTen = hoTen; }
        public String getSdt() { return sdt; }
        public void setSdt(String sdt) { this.sdt = sdt; }
        public String getSoPhong() { return soPhong; }
        public void setSoPhong(String soPhong) { this.soPhong = soPhong; }
        public String getNgayDenHienThi() { return ngayDenHienThi; }
        public void setNgayDenHienThi(String ngayDenHienThi) { this.ngayDenHienThi = ngayDenHienThi; }
        public String getNgayDiHienThi() { return ngayDiHienThi; }
        public void setNgayDiHienThi(String ngayDiHienThi) { this.ngayDiHienThi = ngayDiHienThi; }
        public String getTrangThai() { return trangThai; }
        public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
        public String getTrangThaiPhong() { return trangThaiPhong; }
        public void setTrangThaiPhong(String trangThaiPhong) { this.trangThaiPhong = trangThaiPhong; }
        public int getSoSuCo() { return soSuCo; }
        public void setSoSuCo(int soSuCo) { this.soSuCo = soSuCo; }
        public long getTongDenBu() { return tongDenBu; }
        public void setTongDenBu(long tongDenBu) { this.tongDenBu = tongDenBu; }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String base = req.getContextPath() + req.getServletPath();
        String prefix = req.getContextPath() + (req.getServletPath().startsWith("/quanly") ? "/quanly" : "/letan");
        req.setAttribute("base", base);
        req.setAttribute("prefix", prefix);
        req.setAttribute("checkinUrl", prefix + "/checkin");
        req.setAttribute("fromCheckout", "1".equals(req.getParameter("fromCheckout")));

        int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
        try {
            if (datPhongId <= 0) {
                req.setAttribute("hoadonUrl", prefix + "/hoadon");
                req.setAttribute("dsChoKiemKe", layDanhSachChoKiemKe());
                req.setAttribute("dsThietBiPhong", Collections.emptyList());
                req.setAttribute("dsDenBu", Collections.emptyList());
                req.setAttribute("tongDenBu", 0L);
                req.getRequestDispatcher("/WEB-INF/views/quanly/kiemke.jsp").forward(req, resp);
                return;
            }

            Booking booking = bookingDao.layTheoId(datPhongId);
            if (!duocPhepKiemKe(booking)) {
                req.setAttribute("loi", "Chỉ kiểm kê được đơn đang lưu trú hoặc đã trả phòng");
                req.setAttribute("hoadonUrl", prefix + "/hoadon");
                req.setAttribute("dsChoKiemKe", layDanhSachChoKiemKe());
                req.setAttribute("dsThietBiPhong", Collections.emptyList());
                req.setAttribute("dsDenBu", Collections.emptyList());
                req.setAttribute("tongDenBu", 0L);
                req.getRequestDispatcher("/WEB-INF/views/quanly/kiemke.jsp").forward(req, resp);
                return;
            }

            hienTrang(req, resp, booking, prefix);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (!CsrfUtil.hopLe(req)) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String base = req.getContextPath() + req.getServletPath();
        String prefix = req.getContextPath() + (req.getServletPath().startsWith("/quanly") ? "/quanly" : "/letan");
        req.setAttribute("base", base);
        req.setAttribute("prefix", prefix);
        req.setAttribute("checkinUrl", prefix + "/checkin");
        boolean fromCheckout = "1".equals(req.getParameter("fromCheckout"));
        req.setAttribute("fromCheckout", fromCheckout);

        int datPhongId = soNguyen(req.getParameter("datPhongId"), 0);
        String actionRaw = req.getParameter("action");
        String action = (actionRaw == null || actionRaw.isBlank()) ? "capnhat" : actionRaw.trim();

        try {
            Booking booking = (datPhongId > 0) ? bookingDao.layTheoId(datPhongId) : null;
            if (!duocPhepKiemKe(booking)) {
                req.setAttribute("loi", "Chỉ kiểm kê được đơn đang lưu trú hoặc đã trả phòng");
                req.setAttribute("hoadonUrl", prefix + "/hoadon");
                req.setAttribute("dsChoKiemKe", layDanhSachChoKiemKe());
                req.setAttribute("dsThietBiPhong", Collections.emptyList());
                req.setAttribute("dsDenBu", Collections.emptyList());
                req.setAttribute("tongDenBu", 0L);
                req.getRequestDispatcher("/WEB-INF/views/quanly/kiemke.jsp").forward(req, resp);
                return;
            }

            String redirectUrl = base + "?datPhongId=" + datPhongId + (fromCheckout ? "&fromCheckout=1" : "");

            if ("themDenBu".equals(action)) {
                xuLyThemDenBu(req, resp, booking, prefix, redirectUrl);
                return;
            }
            if ("xoaDenBu".equals(action)) {
                int denBuId = soNguyen(req.getParameter("denBuId"), 0);
                if (denBuId <= 0) {
                    req.getSession().setAttribute("flashLoi", "Mã biên bản đền bù không hợp lệ");
                } else {
                    String loiXoa = compensationDao.xoa(denBuId, datPhongId);
                    if (loiXoa != null) {
                        req.getSession().setAttribute("flashLoi", loiXoa);
                    } else {
                        req.getSession().setAttribute("flashOk", "Đã xóa khoản đền bù #" + denBuId + ".");
                    }
                }
                resp.sendRedirect(redirectUrl);
                return;
            }
            if (!"capnhat".equals(action)) {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            int id = soNguyen(req.getParameter("id"), 0);
            String tinhTrangRaw = req.getParameter("tinhTrang");
            String ghiChuRaw = req.getParameter("ghiChu");
            String tinhTrang = (tinhTrangRaw == null) ? "" : tinhTrangRaw.trim();
            String ghiChu = (ghiChuRaw == null) ? "" : ghiChuRaw.trim();

            RoomEquipment thietBi = (id > 0) ? roomEquipmentDao.layTheoId(id) : null;
            if (thietBi == null || thietBi.getPhongId() != booking.getPhongId()) {
                req.setAttribute("loi", "Thiết bị trong phòng không tồn tại");
                hienTrang(req, resp, booking, prefix);
                return;
            }

            String loi = null;
            if (!TINH_TRANG.contains(tinhTrang)) {
                loi = "Tình trạng không hợp lệ";
            } else if (ghiChu.length() > 255) {
                loi = "Ghi chú tối đa 255 ký tự";
            }

            if (loi != null) {
                req.setAttribute("loi", loi);
                req.setAttribute("loiId", id);
                req.setAttribute("tinhTrangNhap", tinhTrang);
                req.setAttribute("ghiChuNhap", ghiChuRaw);
                hienTrang(req, resp, booking, prefix);
                return;
            }

            thietBi.setTinhTrang(tinhTrang);
            thietBi.setGhiChu(ghiChu.isEmpty() ? null : ghiChu);
            roomEquipmentDao.sua(thietBi);

            req.getSession().setAttribute("flashOk",
                    "Đã cập nhật tình trạng cho thiết bị \"" + thietBi.getTenThietBi() + "\".");
            resp.sendRedirect(redirectUrl);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void xuLyThemDenBu(HttpServletRequest req, HttpServletResponse resp,
                               Booking booking, String prefix, String redirectUrl)
            throws SQLException, ServletException, IOException {
        int id = soNguyen(req.getParameter("id"), 0);
        String soLuongRaw = req.getParameter("soLuongDenBu");
        String donGiaRaw = req.getParameter("donGiaDenBu");
        String tinhTrangRaw = req.getParameter("tinhTrangDenBu");
        String ghiChuRaw = req.getParameter("ghiChuDenBu");
        boolean capNhatTinhTrang = "1".equals(req.getParameter("capNhatTinhTrang"));

        String tinhTrang = (tinhTrangRaw == null) ? "" : tinhTrangRaw.trim();
        String ghiChu = (ghiChuRaw == null) ? "" : ghiChuRaw.trim();

        RoomEquipment thietBi = (id > 0) ? roomEquipmentDao.layTheoId(id) : null;
        if (thietBi == null || thietBi.getPhongId() != booking.getPhongId()) {
            req.setAttribute("loi", "Thiết bị trong phòng không tồn tại");
            hienTrang(req, resp, booking, prefix);
            return;
        }

        int soLuong = soNguyen(soLuongRaw, 0);
        // Nếu bỏ trống ô đơn giá thì tự lấy từ thiet_bi.don_gia
        long donGia = (donGiaRaw == null || donGiaRaw.isBlank())
                ? thietBi.getGiaDenBu()
                : parseTien(donGiaRaw);
        String loi = null;

        if (!TINH_TRANG_DEN_BU.contains(tinhTrang)) {
            loi = "Loại sự cố đền bù không hợp lệ";
        } else if (soLuong <= 0 || soLuong > thietBi.getSoLuong()) {
            loi = "Số lượng đền bù phải từ 1 đến " + thietBi.getSoLuong();
        } else if (donGia <= 0 || donGia > 10_000_000_000L) {
            loi = "Đơn giá đền bù phải lớn hơn 0 (vui lòng nhập giá hoặc cập nhật trong danh mục thiết bị)";
        } else if (ghiChu.length() > 255) {
            loi = "Ghi chú đền bù tối đa 255 ký tự";
        }

        if (loi == null) {
            Compensation d = new Compensation();
            d.setDatPhongId(booking.getId());
            d.setPhongId(booking.getPhongId());
            d.setThietBiId(thietBi.getThietBiId());
            d.setSoLuong(soLuong);
            d.setDonGia(donGia);

            // Bảng phong_thiet_bi chỉ có ENUM('TOT','HONG','DANG_SUA') nên MAT quy về HONG
            String tinhTrangPhongMoi = null;
            String ghiChuMacDinh = null;
            if (capNhatTinhTrang) {
                tinhTrangPhongMoi = "DANG_SUA".equals(tinhTrang) ? "DANG_SUA" : "HONG";
                if ("MAT".equals(tinhTrang)) {
                    ghiChuMacDinh = ghiChu.isEmpty() ? "Làm mất thiết bị" : ("Làm mất: " + ghiChu);
                } else {
                    ghiChuMacDinh = ghiChu;
                }
                if (ghiChuMacDinh.length() > 255) {
                    ghiChuMacDinh = ghiChuMacDinh.substring(0, 255);
                }
            }

            loi = compensationDao.themVaCapNhat(d, tinhTrangPhongMoi, ghiChuMacDinh, thietBi.getSoLuong());
        }

        if (loi != null) {
            req.setAttribute("loi", loi);
            req.setAttribute("moModalDenBu", true);
            req.setAttribute("loiDenBuId", id);
            req.setAttribute("soLuongDenBuNhap", soLuongRaw);
            req.setAttribute("donGiaDenBuNhap", donGiaRaw);
            req.setAttribute("tinhTrangDenBuNhap", tinhTrang);
            req.setAttribute("ghiChuDenBuNhap", ghiChuRaw);
            hienTrang(req, resp, booking, prefix);
            return;
        }

        req.getSession().setAttribute("flashOk",
                "Đã lập biên bản đền bù cho \"" + thietBi.getTenThietBi() + "\" (SL: " + soLuong + ").");
        resp.sendRedirect(redirectUrl);
    }


    private boolean duocPhepKiemKe(Booking booking) {
        return booking != null
                && ("DA_NHAN_PHONG".equals(booking.getTrangThai())
                    || "DA_TRA_PHONG".equals(booking.getTrangThai()));
    }

    private List<DonKiemKe> layDanhSachChoKiemKe() throws SQLException {
        String sql = "SELECT d.id, d.ngay_den, d.ngay_di, d.trang_thai, "
                + "k.ho_ten, k.sdt, p.so_phong, p.trang_thai AS trang_thai_phong, "
                + "COALESCE((SELECT COUNT(*) FROM den_bu db WHERE db.dat_phong_id = d.id), 0) AS so_su_co, "
                + "COALESCE((SELECT SUM(db.so_luong * db.don_gia) FROM den_bu db WHERE db.dat_phong_id = d.id), 0) AS tong_den_bu "
                + "FROM dat_phong d "
                + "JOIN khach_hang k ON d.khach_hang_id = k.id "
                + "JOIN phong p ON d.phong_id = p.id "
                + "WHERE d.trang_thai IN ('DA_NHAN_PHONG', 'DA_TRA_PHONG') "
                + "ORDER BY (d.trang_thai = 'DA_NHAN_PHONG') DESC, d.ngay_di DESC, d.id DESC "
                + "LIMIT 100";

        List<DonKiemKe> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                DonKiemKe d = new DonKiemKe();
                d.setId(rs.getInt("id"));
                d.setHoTen(rs.getString("ho_ten"));
                d.setSdt(rs.getString("sdt"));
                d.setSoPhong(rs.getString("so_phong"));
                d.setTrangThai(rs.getString("trang_thai"));
                d.setTrangThaiPhong(rs.getString("trang_thai_phong"));
                d.setSoSuCo(rs.getInt("so_su_co"));
                d.setTongDenBu(rs.getLong("tong_den_bu"));
                Timestamp tsDen = rs.getTimestamp("ngay_den");
                Timestamp tsDi = rs.getTimestamp("ngay_di");
                d.setNgayDenHienThi(tsDen != null ? tsDen.toLocalDateTime().format(FMT) : "");
                d.setNgayDiHienThi(tsDi != null ? tsDi.toLocalDateTime().format(FMT) : "");
                list.add(d);
            }
        }
        return list;
    }

    private void hienTrang(HttpServletRequest req, HttpServletResponse resp, Booking booking, String prefix)
            throws SQLException, ServletException, IOException {
        Room phong = roomDao.layTheoId(booking.getPhongId());
        boolean daTraPhong = "DA_TRA_PHONG".equals(booking.getTrangThai());
        Invoice hoaDon = daTraPhong ? invoiceDao.layTheoDatPhong(booking.getId()) : null;
        boolean daThanhToan = hoaDon != null && hoaDon.isDaThanhToan();

        List<Compensation> dsDenBu = compensationDao.layTheoDatPhong(booking.getId());
        long tongDenBu = 0;
        for (Compensation c : dsDenBu) {
            tongDenBu += c.getThanhTien();
        }

        req.setAttribute("booking", booking);
        req.setAttribute("phong", phong);
        req.setAttribute("daTraPhong", daTraPhong);
        req.setAttribute("hoaDon", hoaDon);
        req.setAttribute("daThanhToan", daThanhToan);
        req.setAttribute("ngayDenHienThi", booking.getNgayDen() != null ? booking.getNgayDen().format(FMT) : "");
        req.setAttribute("ngayDiHienThi", booking.getNgayDi() != null ? booking.getNgayDi().format(FMT) : "");
        req.setAttribute("hoadonUrl", daTraPhong
                ? (prefix + "/hoadon?datPhongId=" + booking.getId())
                : (prefix + "/hoadon"));
        req.setAttribute("dsThietBiPhong", roomEquipmentDao.layTheoPhong(booking.getPhongId()));
        req.setAttribute("dsDenBu", dsDenBu);
        req.setAttribute("tongDenBu", tongDenBu);
        req.getRequestDispatcher("/WEB-INF/views/quanly/kiemke.jsp").forward(req, resp);
    }

    private int soNguyen(String s, int macDinh) {
        if (s == null) return macDinh;
        String chuoi = s.trim();
        if (chuoi.isEmpty()) return macDinh;
        try {
            return Integer.parseInt(chuoi);
        } catch (NumberFormatException e) {
            return macDinh;
        }
    }

    private long parseTien(String s) {
        if (s == null) return -1;
        String cleaned = s.trim().replaceAll("[.,\\s]", "");
        if (!cleaned.matches("\\d{1,12}")) return -1;
        try {
            return Long.parseLong(cleaned);
        } catch (NumberFormatException e) {
            return -1;
        }
    }
}
