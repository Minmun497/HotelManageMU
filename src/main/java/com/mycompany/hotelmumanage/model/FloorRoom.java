package com.mycompany.hotelmumanage.model;

// Một ô phòng trên sơ đồ: số phòng, loại, trạng thái
public class FloorRoom {
    private int id;
    private String soPhong;
    private Integer tang;        // null = chưa gán tầng
    private String trangThai;    // TRONG / DANG_O / DANG_DON_DEP / BAO_TRI
    private String tenLoai;
    private String hinhThuc;     // QUA_DEM (phòng ở) / THEO_GIO (phòng họp)

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }
    public Integer getTang() { return tang; }
    public void setTang(Integer tang) { this.tang = tang; }
    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
    public String getTenLoai() { return tenLoai; }
    public void setTenLoai(String tenLoai) { this.tenLoai = tenLoai; }
    public String getHinhThuc() { return hinhThuc; }
    public void setHinhThuc(String hinhThuc) { this.hinhThuc = hinhThuc; }

    public boolean isPhongHop() {
        return "THEO_GIO".equals(hinhThuc);
    }

    // Tên class CSS theo trạng thái (JSP dùng để tô màu)
    public String getLopCss() {
        if ("TRONG".equals(trangThai)) return "trangthai-trong";
        if ("DANG_O".equals(trangThai)) return "trangthai-dango";
        if ("DANG_DON_DEP".equals(trangThai)) return "trangthai-dondep";
        if ("BAO_TRI".equals(trangThai)) return "trangthai-baotri";
        return "trangthai-khac";   // trạng thái lạ: vẫn hiện, không lỗi
    }

    // Chữ tiếng Việt cho trạng thái (phòng họp "đang ở" hiểu là "đang dùng")
    public String getTrangThaiHienThi() {
        if ("TRONG".equals(trangThai)) return "Trống";
        if ("DANG_O".equals(trangThai)) return isPhongHop() ? "Đang dùng" : "Đang ở";
        if ("DANG_DON_DEP".equals(trangThai)) return "Đang dọn dẹp";
        if ("BAO_TRI".equals(trangThai)) return "Bảo trì";
        return trangThai;
    }
}
