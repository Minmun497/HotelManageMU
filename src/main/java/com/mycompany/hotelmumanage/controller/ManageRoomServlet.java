package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.dao.RoomTypeDAO;
import com.mycompany.hotelmumanage.model.Room;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

@WebServlet("/quanly/phong")
public class ManageRoomServlet extends HttpServlet {

    private static final List<String> TRANG_THAI = List.of("TRONG", "DANG_O", "DANG_DON_DEP", "BAO_TRI");
    private static final String LOI_CHUYEN_TRANG_THAI =
            "Không thể chuyển trạng thái phòng theo cách này (phòng đang có khách hoặc đang chờ dọn chỉ đổi qua nhận/trả phòng)";
    private final RoomDAO dao = new RoomDAO();
    private final RoomTypeDAO loaiDao = new RoomTypeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String action = req.getParameter("action");
            if ("them".equals(action)) {
                hienForm(req, resp);
            } else if ("sua".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                Room r = (id > 0) ? dao.layTheoId(id) : null;
                if (r == null) {
                    resp.sendRedirect(req.getContextPath() + "/quanly/phong");
                    return;
                }
                req.setAttribute("phong", r);
                hienForm(req, resp);
            } else {
                hienDanhSach(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            String action = req.getParameter("action");
            if ("xoa".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                if (id > 0) {
                    try {
                        dao.xoa(id);
                    } catch (SQLIntegrityConstraintViolationException e) {
                        req.setAttribute("loi", "Không xóa được: phòng này đã có lịch sử đặt hoặc sử dụng");
                        hienDanhSach(req, resp);
                        return;
                    }
                }
            } else if ("luu".equals(action)) {
                Room r = new Room();
                String soPhongRaw = req.getParameter("soPhong");
                r.setSoPhong(soPhongRaw == null ? "" : soPhongRaw.trim());

                String loi = null;
                String tangRaw = req.getParameter("tang");
                String tangStr = (tangRaw == null) ? "" : tangRaw.trim();
                if (!tangStr.isEmpty()) {
                    try {
                        r.setTang(Integer.valueOf(tangStr));
                    } catch (NumberFormatException e) {
                        loi = "Tầng phải là số";
                    }
                }

                String loaiStr = req.getParameter("loaiPhongId");
                try {
                    r.setLoaiPhongId(Integer.parseInt(loaiStr == null ? "" : loaiStr.trim()));
                } catch (NumberFormatException e) {
                    r.setLoaiPhongId(0);
                }
                if (loi == null && r.getLoaiPhongId() <= 0) {
                    loi = "Vui lòng chọn loại phòng";
                }

                String idStr = req.getParameter("id");
                if (idStr != null && !idStr.trim().isEmpty()) {
                    try {
                        int id = Integer.parseInt(idStr.trim());
                        if (id <= 0) {
                            if (loi == null) loi = "ID phòng không hợp lệ";
                        } else {
                            r.setId(id);
                        }
                    } catch (NumberFormatException e) {
                        if (loi == null) loi = "ID phòng không hợp lệ";
                    }
                }

                String trangThaiRaw = req.getParameter("trangThai");
                String trangThaiMoi = (trangThaiRaw == null) ? "" : trangThaiRaw.trim();

                if (r.getId() == 0) {
                    r.setTrangThai("TRONG");
                    if (loi == null) {
                        if (r.getSoPhong().isEmpty()) loi = "Số phòng không được để trống";
                        else if (r.getLoaiPhongId() <= 0) loi = "Vui lòng chọn loại phòng";
                        else if (dao.tonTaiSoPhong(r.getSoPhong(), 0)) loi = "Số phòng đã tồn tại";
                    }
                    if (loi != null) {
                        chuyenVeForm(req, resp, loi, r, tangRaw, null);
                        return;
                    }
                    dao.them(r);
                } else {
                    Room hienTai = dao.layTheoId(r.getId());
                    if (hienTai == null) {
                        resp.sendRedirect(req.getContextPath() + "/quanly/phong");
                        return;
                    }
                    r.setTrangThai(hienTai.getTrangThai());

                    if (loi == null) {
                        if (r.getSoPhong().isEmpty()) loi = "Số phòng không được để trống";
                        else if (r.getLoaiPhongId() <= 0) loi = "Vui lòng chọn loại phòng";
                        else if (dao.tonTaiSoPhong(r.getSoPhong(), r.getId())) loi = "Số phòng đã tồn tại";
                    }

                    boolean doiTrangThai = !trangThaiMoi.isEmpty()
                            && !trangThaiMoi.equals(hienTai.getTrangThai());
                    if (loi == null && doiTrangThai
                            && !chuyenTrangThaiHopLe(hienTai.getTrangThai(), trangThaiMoi)) {
                        loi = LOI_CHUYEN_TRANG_THAI;
                    }

                    String trangThaiChon = ("TRONG".equals(trangThaiMoi) || "BAO_TRI".equals(trangThaiMoi))
                            ? trangThaiMoi : null;
                    if (loi != null) {
                        chuyenVeForm(req, resp, loi, r, tangRaw, trangThaiChon);
                        return;
                    }

                    if (doiTrangThai) {
                        String loiTrangThai = dao.doiTrangThaiThuCong(r.getId(), trangThaiMoi);
                        if (loiTrangThai != null) {
                            Room capNhat = dao.layTheoId(r.getId());
                            if (capNhat == null) {
                                resp.sendRedirect(req.getContextPath() + "/quanly/phong");
                                return;
                            }
                            r.setTrangThai(capNhat.getTrangThai());
                            chuyenVeForm(req, resp, loiTrangThai, r, tangRaw, trangThaiChon);
                            return;
                        }
                    }

                    dao.sua(r);
                }
            }
            resp.sendRedirect(req.getContextPath() + "/quanly/phong");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private static final int SO_DONG = 10;   // số phòng mỗi trang (đặt cạnh TRANG_THAI)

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

private void hienDanhSach(HttpServletRequest req, HttpServletResponse resp)
        throws SQLException, ServletException, IOException {
    String tuKhoa = req.getParameter("tuKhoa");
    if (tuKhoa == null) tuKhoa = "";
    tuKhoa = tuKhoa.trim();
    String trangThai = req.getParameter("trangThai");
    if (trangThai == null || !TRANG_THAI.contains(trangThai)) trangThai = "";
    int loaiId = soNguyen(req.getParameter("loaiPhongId"), 0);
    int trang = soNguyen(req.getParameter("trang"), 1);

    int tongSo = dao.dem(tuKhoa, trangThai, loaiId);
    int tongTrang = Math.max(1, (int) Math.ceil((double) tongSo / SO_DONG));
    if (trang < 1) trang = 1;
    if (trang > tongTrang) trang = tongTrang;

    req.setAttribute("dsPhong", dao.timKiem(tuKhoa, trangThai, loaiId, trang, SO_DONG));
    req.setAttribute("dsLoaiPhong", loaiDao.layTatCa());
    req.setAttribute("tuKhoa", tuKhoa);
    req.setAttribute("trangThai", trangThai);
    req.setAttribute("loaiPhongId", loaiId);
    req.setAttribute("trang", trang);
    req.setAttribute("tongTrang", tongTrang);
    req.setAttribute("tongSo", tongSo);
    req.getRequestDispatcher("/WEB-INF/views/quanly/phong.jsp").forward(req, resp);
}

    private void hienForm(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        req.setAttribute("dsLoaiPhong", loaiDao.layTatCa());   // để vẽ ô chọn loại phòng
        req.getRequestDispatcher("/WEB-INF/views/quanly/phong-form.jsp").forward(req, resp);
    }

    private boolean chuyenTrangThaiHopLe(String hienTai, String moi) {
        if ("TRONG".equals(moi)) {
            return "DANG_DON_DEP".equals(hienTai) || "BAO_TRI".equals(hienTai);
        }
        if ("BAO_TRI".equals(moi)) {
            return "TRONG".equals(hienTai) || "DANG_DON_DEP".equals(hienTai);
        }
        return false;
    }

    private void chuyenVeForm(HttpServletRequest req, HttpServletResponse resp,
                              String loi, Room phong, String tangNhap, String trangThaiChon)
            throws SQLException, ServletException, IOException {
        req.setAttribute("loi", loi);
        req.setAttribute("phong", phong);
        req.setAttribute("tangNhap", tangNhap);
        if (trangThaiChon != null) {
            req.setAttribute("trangThaiChon", trangThaiChon);
        }
        hienForm(req, resp);
    }
}