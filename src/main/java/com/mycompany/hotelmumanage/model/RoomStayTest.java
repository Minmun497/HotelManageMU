package com.mycompany.hotelmumanage.model;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

import com.mycompany.hotelmumanage.util.GioHop;
import java.time.LocalDateTime;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

// RoomStay không cần database: tính tiền phòng và định dạng ngày hiển thị.
class RoomStayTest {

    private RoomStay phongQuaDem(int soDem, long donGia) {
        RoomStay s = new RoomStay();
        s.setTheoGio(false);
        s.setSoDem(soDem);
        s.setDonGia(donGia);
        return s;
    }

    private RoomStay phongHop(int soBlock, long donGia) {
        RoomStay s = new RoomStay();
        s.setTheoGio(true);
        s.setSoBlock(soBlock);
        s.setDonGia(donGia);
        return s;
    }

    @Test
    @DisplayName("Mặc định là phòng qua đêm (không tính theo giờ)")
    void macDinhQuaDem() {
        assertFalse(new RoomStay().isTheoGio());
    }

    @Test
    @DisplayName("Phòng qua đêm: 3 đêm x 400.000 = 1.200.000")
    void quaDem3Dem() {
        assertEquals(1_200_000L, phongQuaDem(3, 400000).getThanhTien());
    }

    @Test
    @DisplayName("Phòng qua đêm: biên - 1 đêm bằng đúng đơn giá")
    void quaDem1Dem() {
        assertEquals(400000L, phongQuaDem(1, 400000).getThanhTien());
    }

    @Test
    @DisplayName("Phòng qua đêm: 0 đêm là 0 đồng (số đêm tối thiểu 1 do truy vấn ở InvoiceDAO bảo đảm)")
    void quaDem0Dem() {
        assertEquals(0L, phongQuaDem(0, 400000).getThanhTien());
    }

    @Test
    @DisplayName("Phòng qua đêm: nhiều đêm, đơn giá lớn không tràn số")
    void quaDemSoLon() {
        assertEquals(30L * 900_000_000L, phongQuaDem(30, 900_000_000L).getThanhTien());
    }

    @Test
    @DisplayName("Phòng họp: tính theo block, 2 block x 200.000 = 200.000")
    void phongHop2Block() {
        assertEquals(200000L, phongHop(2, 200000).getThanhTien());
    }

    @Test
    @DisplayName("Phòng họp: 3 block x 200.000 = 300.000, bằng GioHop.tienPhong")
    void phongHop3Block() {
        RoomStay s = phongHop(3, 200000);
        assertEquals(300000L, s.getThanhTien());
        assertEquals(GioHop.tienPhong(200000, 3), s.getThanhTien());
    }

    @Test
    @DisplayName("Phòng họp: số đêm không ảnh hưởng tiền khi tính theo giờ")
    void phongHopBoQuaSoDem() {
        RoomStay s = phongHop(2, 200000);
        s.setSoDem(99);
        assertEquals(200000L, s.getThanhTien());
    }

    @Test
    @DisplayName("Phòng qua đêm: số block không ảnh hưởng tiền")
    void quaDemBoQuaSoBlock() {
        RoomStay s = phongQuaDem(2, 400000);
        s.setSoBlock(99);
        assertEquals(800000L, s.getThanhTien());
    }

    @Test
    @DisplayName("Ngày hiển thị có dạng dd/MM/yyyy HH:mm")
    void dinhDangNgayHienThi() {
        RoomStay s = new RoomStay();
        s.setTuNgay(LocalDateTime.of(2026, 11, 5, 14, 0));
        s.setDenNgay(LocalDateTime.of(2026, 11, 6, 9, 5));
        assertEquals("05/11/2026 14:00", s.getTuNgayHienThi());
        assertEquals("06/11/2026 09:05", s.getDenNgayHienThi());
    }

    @Test
    @DisplayName("Ngày hiển thị: chưa có ngày thì là chuỗi rỗng (không lỗi)")
    void ngayHienThiRongKhiNull() {
        RoomStay s = new RoomStay();
        assertEquals("", s.getTuNgayHienThi());
        assertEquals("", s.getDenNgayHienThi());
    }
}
