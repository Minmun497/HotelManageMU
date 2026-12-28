package com.mycompany.hotelmumanage.controller;

import com.mycompany.hotelmumanage.dao.RoomDAO;
import com.mycompany.hotelmumanage.dao.RoomTypeDAO;
import com.mycompany.hotelmumanage.model.Room;
import com.mycompany.hotelmumanage.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.List;

@WebServlet({"/quanly/phong", "/letan/phong"})
public class ManageRoomServlet extends HttpServlet {

    private static final List<String> TRANG_THAI = List.of("TRONG", "DANG_O", "DANG_DON_DEP", "BAO_TRI");
    private static final String LOI_CHUYEN_TRANG_THAI =
            "Không thể chuyển trạng thái phòng theo cách này (phòng đang có khách hoặc đang chờ dọn chỉ đổi qua nhận/trả phòng)";
    private static final int SO_DONG = 10;

    private final RoomDAO dao = new RoomDAO();
    private final RoomTypeDAO loaiDao = new RoomTypeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        boolean quanLy = laQuanLy(req);
        String baseUrl = duongDanGoc(req, quanLy);
        try {
            String action = req.getParameter("action");
            if ("them".equals(action)) {
                if (!quanLy) {
                    resp.sendRedirect(baseUrl);
                    return;
                }
                hienForm(req, resp);
            } else if ("sua".equals(action)) {
                if (!quanLy) {
                    resp.sendRedirect(baseUrl);
                    return;
                }
                int id = soNguyen(req.getParameter("id"), 0);
                Room r = (id > 0) ? dao.layTheoId(id) : null;
                if (r == null) {
                    resp.sendRedirect(baseUrl);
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
        boolean quanLy = laQuanLy(req);
        String baseUrl = duongDanGoc(req, quanLy);
        try {
            String action = req.getParameter("action");

            if ("doiTrangThai".equals(action)) {
                int id = soNguyen(req.getParameter("id"), 0);
                String trangThaiRaw = req.getParameter("trangThai");
                String trangThaiMoi = (trangThaiRaw == null) ? "" : trangThaiRaw.trim();
                Room hienTai = (id > 0) ? dao.layTheoId(id) : null;
                if (hienTai == null) {
                    resp.sendRedirect(baseUrl);
                    return;
                }
                if (!trangThaiMoi.isEmpty() && !trangThaiMoi.equals(hienTai.getTrangThai())) {
                    if (!chuyenTrangThaiHopLe(hienTai.getTrangThai(), trangThaiMoi)) {
                        req.setAttribute("loi", LOI_CHUYEN_TRANG_THAI);
                        hienDanhSach(req, resp);
                        return;
                    }
                    String loiTrangThai = dao.doiTrangThaiThuCong(id, trangThaiMoi);
                    if (loiTrangThai != null) {
                        req.setAttribute("loi", loiTrangThai);
                        hienDanhSach(req, resp);
                        return;
                    }
                }
                resp.sendRedirect(baseUrl);
                return;
            }

            if (!quanLy) {
                resp.sendRedirect(baseUrl);
                return;
            }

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
                boolean veSoDo = "sodophong".equals(req.getParameter("redirect"));
                String soDoUrl = req.getContextPath() + "/quanly/sodophong";

                Room r = new Room();
                String soPhongRaw = req.getParameter("soPhong");
                r.setSoPhong(soPhongRaw == null ? "" : soPhongRaw.trim());

                String loi = null;
                String tangRaw = req.getParameter("tang");
                String tangStr = (tangRaw == null) ? "" : tangRaw.trim();
                if (!tangStr.isEmpty()) {
                    try {
                        int tangVal = Integer.parseInt(tangStr);
                        if (tangVal < 0) {
                            loi = "Tầng không được là số âm";
                        } else {
                            r.setTang(Integer.valueOf(tangVal));
                        }
                    } catch (NumberFormatException e) {
                        loi = "Tầng phải là số";
                    }
                }

                String loaiStr = req.getParameter("loaiPhongId");
                try {
                    r.setLoaiPhongId(Integer.parseInt(loaiStr == null ? "" : loaiStr.trim()));
                } catch (NumberFormatException e) {
                    if (loi == null) loi = "Vui lòng chọn loại phòng";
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
                        else if (dao.tonTaiSoPhong(r.getSoPhong(), 0)) loi = "Số phòng " + r.getSoPhong() + " đã tồn tại";
                    }
                    if (loi != null) {
                        if (veSoDo) {
                            chuyenVeSoDoLoi(req, resp, soDoUrl, loi, r.getSoPhong(), tangStr, r.getLoaiPhongId());
                            return;
                        }
                        chuyenVeForm(req, resp, loi, r, tangRaw, null);
                        return;
                    }
                    try {
                        dao.them(r);
                    } catch (SQLIntegrityConstraintViolationException e) {
                        String loiTrung = "Số phòng " + r.getSoPhong() + " đã tồn tại";
                        if (veSoDo) {
                            chuyenVeSoDoLoi(req, resp, soDoUrl, loiTrung, r.getSoPhong(), tangStr, r.getLoaiPhongId());
                            return;
                        }
                        chuyenVeForm(req, resp, loiTrung, r, tangRaw, null);
                        return;
                    }
                    if (veSoDo) {
                        HttpSession session = req.getSession();
                        String moTaTang = (r.getTang() != null) ? (" (Tầng " + r.getTang() + ")") : "";
                        session.setAttribute("flashOk", "Đã thêm phòng " + r.getSoPhong() + moTaTang + " thành công!");
                        session.setAttribute("flashPhongMoi", r.getSoPhong());
                        resp.sendRedirect(soDoUrl);
                        return;
                    }
                } else {
                    Room hienTai = dao.layTheoId(r.getId());
                    if (hienTai == null) {
                        resp.sendRedirect(baseUrl);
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
                    if (loi == null && r.getLoaiPhongId() != hienTai.getLoaiPhongId()
                            && dao.coDonHoatDong(r.getId())) {
                        loi = "Phòng đang có đơn đặt, không đổi được loại phòng";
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
                                resp.sendRedirect(baseUrl);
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
            resp.sendRedirect(baseUrl);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private boolean laQuanLy(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;
        return u != null && "QUAN_LY".equals(u.getVaiTro());
    }

    private String duongDanGoc(HttpServletRequest req, boolean quanLy) {
        return req.getContextPath() + (quanLy ? "/quanly/phong" : "/letan/phong");
    }

    private int soNguyen(String s, int macDinh) {
        try {
            return Integer.parseInt(s);
        } catch (Exception e) {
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
        req.setAttribute("dsLoaiPhong", loaiDao.layTatCa());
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

    private void chuyenVeSoDoLoi(HttpServletRequest req, HttpServletResponse resp, String soDoUrl,
                                 String loi, String soPhong, String tangNhap, int loaiPhongId)
            throws IOException {
        HttpSession session = req.getSession();
        session.setAttribute("flashLoi", loi);
        session.setAttribute("flashMoModal", Boolean.TRUE);
        session.setAttribute("flashSoPhong", soPhong == null ? "" : soPhong);
        session.setAttribute("flashTang", tangNhap == null ? "" : tangNhap);
        session.setAttribute("flashLoaiPhongId", loaiPhongId);
        String tenTang = req.getParameter("tenTang");
        if (tenTang != null && !tenTang.trim().isEmpty()) {
            session.setAttribute("flashTenTang", tenTang.trim());
        }
        resp.sendRedirect(soDoUrl);
    }
}
