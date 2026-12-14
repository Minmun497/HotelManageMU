package com.mycompany.hotelmumanage.util;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

public final class GioHop {

    public static final int GIO_MO = 7;
    public static final int GIO_DONG = 22;
    public static final int BLOCK_PHUT = 30;
    public static final int TOI_THIEU_PHUT = 60;

    private GioHop() {
    }

    public static String kiemTra(LocalDate ngay, LocalTime batDau, LocalTime ketThuc) {
        LocalDate homNay = LocalDate.now();
        if (ngay == null || ngay.isBefore(homNay)) {
            return "Ngày đặt không hợp lệ hoặc trước hôm nay";
        }
        if (batDau == null || ketThuc == null) {
            return "Vui lòng chọn giờ bắt đầu và giờ kết thúc";
        }
        if (batDau.getMinute() % BLOCK_PHUT != 0 || batDau.getSecond() != 0 || batDau.getNano() != 0
                || ketThuc.getMinute() % BLOCK_PHUT != 0 || ketThuc.getSecond() != 0 || ketThuc.getNano() != 0) {
            return "Giờ bắt đầu và giờ kết thúc phải là bội của 30 phút";
        }
        LocalTime gioMo = LocalTime.of(GIO_MO, 0);
        LocalTime gioDong = LocalTime.of(GIO_DONG, 0);
        if (batDau.isBefore(gioMo) || batDau.isAfter(gioDong)
                || ketThuc.isBefore(gioMo) || ketThuc.isAfter(gioDong)) {
            return "Giờ họp phải nằm trong khung 07:00 đến 22:00";
        }
        if (!ketThuc.isAfter(batDau)) {
            return "Giờ kết thúc phải sau giờ bắt đầu";
        }
        long soPhut = Duration.between(batDau, ketThuc).toMinutes();
        if (soPhut < TOI_THIEU_PHUT) {
            return "Thời lượng họp tối thiểu là 60 phút";
        }
        if (ngay.equals(homNay) && batDau.isBefore(LocalTime.now())) {
            return "Giờ bắt đầu không được trước giờ hiện tại";
        }
        return null;
    }

    public static int soBlock(LocalDateTime batDau, LocalDateTime ketThuc) {
        if (batDau == null || ketThuc == null || !ketThuc.isAfter(batDau)) {
            return 0;
        }
        long soPhut = Duration.between(batDau, ketThuc).toMinutes();
        if (soPhut <= 0) {
            return 0;
        }
        return (int) ((soPhut + BLOCK_PHUT - 1) / BLOCK_PHUT);
    }

    public static long tienPhong(long donGiaGio, int soBlock) {
        return (long) soBlock * donGiaGio / 2;
    }
}
