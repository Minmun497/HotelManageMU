package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.dao.RoomTypeDAO;
import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.util.DBConnection;
import com.mycompany.hotelmumanage.util.GioQuyDinh;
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
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet({"/quanly/phongtrong", "/letan/phongtrong", "/khach/phongtrong"})
public class AvailableRoomServlet extends HttpServlet {

    private final RoomDAO dao = new RoomDAO();
    private final RoomTypeDAO loaiDao = new RoomTypeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("base", req.getContextPath() + req.getServletPath());
        req.setAttribute("datPhongBase", req.getContextPath() + req.getServletPath().replace("phongtrong", "datphong"));
        try {
            req.setAttribute("dsLoaiPhong", loaiDao.layTatCa());

            Map<String, String> mapHinhThuc = new HashMap<>();
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement("SELECT ten_loai, hinh_thuc FROM loai_phong");
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    mapHinhThuc.put(rs.getString("ten_loai"), rs.getString("hinh_thuc"));
                }
            }
            req.setAttribute("mapHinhThuc", mapHinhThuc);

            String denStr = req.getParameter("ngayDen");
            String diStr = req.getParameter("ngayDi");
            String gioDenStr = req.getParameter("gioDen");
            String gioDiStr = req.getParameter("gioDi");

            boolean timTrongNgay = denStr != null && denStr.equals(diStr);
            if (gioDenStr == null || gioDenStr.trim().isEmpty()) {
                gioDenStr = timTrongNgay ? "08:00" : String.format("%02d:00", GioQuyDinh.GIO_NHAN);
            }
            if (gioDiStr == null || gioDiStr.trim().isEmpty()) {
                gioDiStr = timTrongNgay ? "18:00" : String.format("%02d:00", GioQuyDinh.GIO_TRA);
            }
            req.setAttribute("gioDen", gioDenStr);
            req.setAttribute("gioDi", gioDiStr);

            if (denStr != null && diStr != null) {
                int loaiId = soNguyen(req.getParameter("loaiPhongId"), 0);
                req.setAttribute("ngayDen", denStr);
                req.setAttribute("ngayDi", diStr);
                req.setAttribute("loaiPhongId", loaiId);
                try {
                    LocalDate den = LocalDate.parse(denStr);
                    LocalDate di = LocalDate.parse(diStr);
                    LocalTime gioNhan = LocalTime.parse(gioDenStr);
                    LocalTime gioTra = LocalTime.parse(gioDiStr);

                    LocalDateTime thoiGianDen = LocalDateTime.of(den, gioNhan);
                    LocalDateTime thoiGianDi = LocalDateTime.of(di, gioTra);

                    if (den.isBefore(LocalDate.now())) {
                        req.setAttribute("loi", "Ngày đến không được ở trong quá khứ");
                    } else if (!thoiGianDi.isAfter(thoiGianDen)) {
                        req.setAttribute("loi", "Thời gian trả phòng phải sau thời gian nhận phòng");
                    } else {
                        boolean trongNgay = den.equals(di);
                        List<Room> tatCaPhongTrong = dao.timPhongTrong(thoiGianDen, thoiGianDi, loaiId);
                        List<Room> ketQuaLoc = new ArrayList<>();

                        for (Room p : tatCaPhongTrong) {
                            String ht = mapHinhThuc.get(p.getTenLoai());
                            if (trongNgay) {
                                if ("THEO_GIO".equals(ht)) {
                                    ketQuaLoc.add(p);
                                }
                            } else {
                                ketQuaLoc.add(p);
                            }
                        }

                        long phut = Duration.between(thoiGianDen, thoiGianDi).toMinutes();
                        long soGio = (long) Math.ceil(phut / 60.0);
                        if (soGio < 1) {
                            soGio = 1;
                        }
                        long soDem = ChronoUnit.DAYS.between(den, di);
                        if (soDem < 1) {
                            soDem = 1;
                        }

                        if (trongNgay && ketQuaLoc.isEmpty() && !tatCaPhongTrong.isEmpty()) {
                            req.setAttribute("loi", "Chưa có hạng phòng hình thức 'Theo giờ' trống trong khung giờ này. Vui lòng tạo loại phòng 'Theo giờ' trong mục Quản lý loại phòng.");
                        }

                        req.setAttribute("trongNgay", trongNgay);
                        req.setAttribute("dsPhongTrong", ketQuaLoc);
                        req.setAttribute("soGio", soGio);
                        req.setAttribute("soDem", soDem);
                    }
                } catch (DateTimeParseException e) {
                    req.setAttribute("loi", "Ngày hoặc giờ không hợp lệ");
                }
            }
            req.getRequestDispatcher("/WEB-INF/views/phongtrong.jsp").forward(req, resp);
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