package com.mycompany.hotelmumanage.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

// Một dòng trong danh sách hóa đơn
public class InvoiceListItem {
    private static final DateTimeFormatter DANG_HIEN_THI = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private int id;
    private int datPhongId;
    private String tenKhach;
    private String sdtKhach;
    private String soPhong;
    private String trangThai;       // CHUA_THANH_TOAN / DA_THANH_TOAN
    private Long tongTien;          // tong_tien đã lưu; null nếu chưa thanh toán
    private String phuongThuc;      // TIEN_MAT / CHUYEN_KHOAN, null nếu chưa thanh toán
    private LocalDateTime ngayTao;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getDatPhongId() { return datPhongId; }
    public void setDatPhongId(int datPhongId) { this.datPhongId = datPhongId; }
    public String getTenKhach() { return tenKhach; }
    public void setTenKhach(String tenKhach) { this.tenKhach = tenKhach; }
    public String getSdtKhach() { return sdtKhach; }
    public void setSdtKhach(String sdtKhach) { this.sdtKhach = sdtKhach; }
    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }
    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
    public Long getTongTien() { return tongTien; }
    public void setTongTien(Long tongTien) { this.tongTien = tongTien; }
    public String getPhuongThuc() { return phuongThuc; }
    public void setPhuongThuc(String phuongThuc) { this.phuongThuc = phuongThuc; }
    public LocalDateTime getNgayTao() { return ngayTao; }
    public void setNgayTao(LocalDateTime ngayTao) { this.ngayTao = ngayTao; }

    public boolean isDaThanhToan() {
        return "DA_THANH_TOAN".equals(trangThai);
    }

    public String getNgayTaoHienThi() {
        return ngayTao == null ? "" : ngayTao.format(DANG_HIEN_THI);
    }

    public String getPhuongThucHienThi() {
        if ("TIEN_MAT".equals(phuongThuc)) return "Tiền mặt";
        if ("CHUYEN_KHOAN".equals(phuongThuc)) return "Chuyển khoản";
        return phuongThuc == null ? "" : phuongThuc;
    }
}
