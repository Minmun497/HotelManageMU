package com.mycompany.hotelmumanage.util;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

// GioQuyDinh chỉ chứa hằng số nên test kiểm tra giá trị quy định và quan hệ giữa hai giờ.
class GioQuyDinhTest {

    @Test
    @DisplayName("Nhận phòng 14:00")
    void gioNhanLa14() {
        assertEquals(14, GioQuyDinh.GIO_NHAN);
    }

    @Test
    @DisplayName("Trả phòng 12:00")
    void gioTraLa12() {
        assertEquals(12, GioQuyDinh.GIO_TRA);
    }

    @Test
    @DisplayName("Giờ trả phòng phải sớm hơn giờ nhận phòng (để kịp dọn phòng)")
    void gioTraSomHonGioNhan() {
        assertTrue(GioQuyDinh.GIO_TRA < GioQuyDinh.GIO_NHAN);
    }

    @Test
    @DisplayName("Hai mốc giờ đều là giờ hợp lệ trong ngày (0 đến 23)")
    void haiMocGioHopLe() {
        assertTrue(GioQuyDinh.GIO_NHAN >= 0 && GioQuyDinh.GIO_NHAN <= 23);
        assertTrue(GioQuyDinh.GIO_TRA >= 0 && GioQuyDinh.GIO_TRA <= 23);
    }
}
