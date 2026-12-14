package com.mycompany.hotelmumanage.model;

import com.mycompany.hotelmumanage.util.GioHop;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class RoomStay {
    private static final DateTimeFormatter DANG_HIEN_THI = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private String soPhong;
    private LocalDateTime tuNgay;
    private LocalDateTime denNgay;
    private long donGia;
    private int soDem;
    private boolean theoGio;
    private int soBlock;

    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }
    public LocalDateTime getTuNgay() { return tuNgay; }
    public void setTuNgay(LocalDateTime tuNgay) { this.tuNgay = tuNgay; }
    public LocalDateTime getDenNgay() { return denNgay; }
    public void setDenNgay(LocalDateTime denNgay) { this.denNgay = denNgay; }
    public long getDonGia() { return donGia; }
    public void setDonGia(long donGia) { this.donGia = donGia; }
    public int getSoDem() { return soDem; }
    public void setSoDem(int soDem) { this.soDem = soDem; }
    public boolean isTheoGio() { return theoGio; }
    public void setTheoGio(boolean theoGio) { this.theoGio = theoGio; }
    public int getSoBlock() { return soBlock; }
    public void setSoBlock(int soBlock) { this.soBlock = soBlock; }

    public long getThanhTien() {
        if (theoGio) {
            return GioHop.tienPhong(donGia, soBlock);
        }
        return soDem * donGia;
    }
    public String getTuNgayHienThi() { return tuNgay == null ? "" : tuNgay.format(DANG_HIEN_THI); }
    public String getDenNgayHienThi() { return denNgay == null ? "" : denNgay.format(DANG_HIEN_THI); }
}