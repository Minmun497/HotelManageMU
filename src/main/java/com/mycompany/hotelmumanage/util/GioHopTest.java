package com.mycompany.hotelmumanage.util;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

// Test các hàm của GioHop không cần database: kiemTra, soBlock, tienPhong.
class GioHopTest {

    private static final String LOI_NGAY = "Ngày đặt không hợp lệ hoặc trước hôm nay";
    private static final String LOI_THIEU_GIO = "Vui lòng chọn giờ bắt đầu và giờ kết thúc";
    private static final String LOI_BOI_30 = "Giờ bắt đầu và giờ kết thúc phải là bội của 30 phút";
    private static final String LOI_KHUNG_GIO = "Giờ họp phải nằm trong khung 07:00 đến 22:00";
    private static final String LOI_KET_THUC = "Giờ kết thúc phải sau giờ bắt đầu";
    private static final String LOI_TOI_THIEU = "Thời lượng họp tối thiểu là 60 phút";
    private static final String LOI_QUA_KHU_HOM_NAY = "Giờ bắt đầu không được trước giờ hiện tại";

    // Dùng NGÀY MAI cho hầu hết test để kết quả không phụ thuộc giờ chạy test
    private static LocalDate ngayMai() {
        return LocalDate.now().plusDays(1);
    }

    private static LocalTime gio(int h, int m) {
        return LocalTime.of(h, m);
    }

    // ===================== kiemTra: trường hợp hợp lệ =====================

    @Test
    @DisplayName("kiemTra: họp 09:00-11:00 ngày mai hợp lệ")
    void kiemTraHopLe() {
        assertNull(GioHop.kiemTra(ngayMai(), gio(9, 0), gio(11, 0)));
    }

    @Test
    @DisplayName("kiemTra: biên - đúng 60 phút (tối thiểu) hợp lệ")
    void kiemTraDung60PhutHopLe() {
        assertNull(GioHop.kiemTra(ngayMai(), gio(9, 0), gio(10, 0)));
    }

    @Test
    @DisplayName("kiemTra: biên - bắt đầu đúng 07:00 (giờ mở cửa) hợp lệ")
    void kiemTraBatDauDungGioMo() {
        assertNull(GioHop.kiemTra(ngayMai(), gio(7, 0), gio(8, 0)));
    }

    @Test
    @DisplayName("kiemTra: biên - kết thúc đúng 22:00 (giờ đóng cửa) hợp lệ")
    void kiemTraKetThucDungGioDong() {
        assertNull(GioHop.kiemTra(ngayMai(), gio(21, 0), gio(22, 0)));
    }

    @Test
    @DisplayName("kiemTra: kín cả khung 07:00-22:00 hợp lệ")
    void kiemTraKinKhungGio() {
        assertNull(GioHop.kiemTra(ngayMai(), gio(7, 0), gio(22, 0)));
    }

    @Test
    @DisplayName("kiemTra: ngày rất xa trong tương lai vẫn hợp lệ")
    void kiemTraNgayXa() {
        assertNull(GioHop.kiemTra(LocalDate.of(2099, 12, 31), gio(9, 0), gio(10, 30)));
    }

    // ===================== kiemTra: ngày =====================

    @Test
    @DisplayName("kiemTra: ngày null bị từ chối")
    void kiemTraNgayNull() {
        assertEquals(LOI_NGAY, GioHop.kiemTra(null, gio(9, 0), gio(11, 0)));
    }

    @Test
    @DisplayName("kiemTra: biên - hôm qua bị từ chối")
    void kiemTraHomQua() {
        assertEquals(LOI_NGAY, GioHop.kiemTra(LocalDate.now().minusDays(1), gio(9, 0), gio(11, 0)));
    }

    @Test
    @DisplayName("kiemTra: ngày rất xa trong quá khứ bị từ chối")
    void kiemTraNgayQuaKhuXa() {
        assertEquals(LOI_NGAY, GioHop.kiemTra(LocalDate.of(2000, 1, 1), gio(9, 0), gio(11, 0)));
    }

    @Test
    @DisplayName("kiemTra: lỗi ngày được báo trước lỗi giờ (thứ tự kiểm tra hiện tại)")
    void kiemTraLoiNgayTruocLoiGio() {
        assertEquals(LOI_NGAY, GioHop.kiemTra(null, null, null));
    }

    // ===================== kiemTra: thiếu giờ =====================

    @Test
    @DisplayName("kiemTra: thiếu giờ bắt đầu")
    void kiemTraThieuBatDau() {
        assertEquals(LOI_THIEU_GIO, GioHop.kiemTra(ngayMai(), null, gio(11, 0)));
    }

    @Test
    @DisplayName("kiemTra: thiếu giờ kết thúc")
    void kiemTraThieuKetThuc() {
        assertEquals(LOI_THIEU_GIO, GioHop.kiemTra(ngayMai(), gio(9, 0), null));
    }

    // ===================== kiemTra: bội của 30 phút =====================

    @Test
    @DisplayName("kiemTra: bắt đầu 09:15 không phải bội của 30 phút")
    void kiemTraBatDauLech15Phut() {
        assertEquals(LOI_BOI_30, GioHop.kiemTra(ngayMai(), gio(9, 15), gio(11, 0)));
    }

    @Test
    @DisplayName("kiemTra: kết thúc 10:45 không phải bội của 30 phút")
    void kiemTraKetThucLech15Phut() {
        assertEquals(LOI_BOI_30, GioHop.kiemTra(ngayMai(), gio(9, 0), gio(10, 45)));
    }

    @Test
    @DisplayName("kiemTra: biên - 09:01 và 09:29 đều lệch, 09:30 hợp lệ")
    void kiemTraBienPhutLech() {
        assertEquals(LOI_BOI_30, GioHop.kiemTra(ngayMai(), gio(9, 1), gio(11, 0)));
        assertEquals(LOI_BOI_30, GioHop.kiemTra(ngayMai(), gio(9, 29), gio(11, 0)));
        assertNull(GioHop.kiemTra(ngayMai(), gio(9, 30), gio(11, 0)));
    }

    @Test
    @DisplayName("kiemTra: có giây khác 0 bị từ chối")
    void kiemTraCoGiay() {
        assertEquals(LOI_BOI_30, GioHop.kiemTra(ngayMai(), LocalTime.of(9, 0, 1), gio(11, 0)));
        assertEquals(LOI_BOI_30, GioHop.kiemTra(ngayMai(), gio(9, 0), LocalTime.of(11, 0, 30)));
    }

    @Test
    @DisplayName("kiemTra: có nano giây khác 0 bị từ chối")
    void kiemTraCoNano() {
        assertEquals(LOI_BOI_30, GioHop.kiemTra(ngayMai(), LocalTime.of(9, 0, 0, 1), gio(11, 0)));
    }

    // ===================== kiemTra: khung giờ 07:00-22:00 =====================

    @Test
    @DisplayName("kiemTra: biên - bắt đầu 06:30 (trước giờ mở) bị từ chối")
    void kiemTraTruocGioMo() {
        assertEquals(LOI_KHUNG_GIO, GioHop.kiemTra(ngayMai(), gio(6, 30), gio(8, 0)));
    }

    @Test
    @DisplayName("kiemTra: biên - kết thúc 22:30 (sau giờ đóng) bị từ chối")
    void kiemTraSauGioDong() {
        assertEquals(LOI_KHUNG_GIO, GioHop.kiemTra(ngayMai(), gio(21, 0), gio(22, 30)));
    }

    @Test
    @DisplayName("kiemTra: bắt đầu 22:30 bị từ chối vì ngoài khung")
    void kiemTraBatDauSauGioDong() {
        assertEquals(LOI_KHUNG_GIO, GioHop.kiemTra(ngayMai(), gio(22, 30), gio(23, 0)));
    }

    @Test
    @DisplayName("kiemTra: kết thúc 00:00 (qua nửa đêm) bị từ chối")
    void kiemTraKetThucNuaDem() {
        assertEquals(LOI_KHUNG_GIO, GioHop.kiemTra(ngayMai(), gio(21, 0), gio(0, 0)));
    }

    // ===================== kiemTra: thứ tự giờ và thời lượng =====================

    @Test
    @DisplayName("kiemTra: biên - kết thúc bằng bắt đầu bị từ chối")
    void kiemTraKetThucBangBatDau() {
        assertEquals(LOI_KET_THUC, GioHop.kiemTra(ngayMai(), gio(9, 0), gio(9, 0)));
    }

    @Test
    @DisplayName("kiemTra: kết thúc trước bắt đầu bị từ chối")
    void kiemTraKetThucTruocBatDau() {
        assertEquals(LOI_KET_THUC, GioHop.kiemTra(ngayMai(), gio(11, 0), gio(9, 0)));
    }

    @Test
    @DisplayName("kiemTra: biên - 22:00 đến 22:00 báo 'kết thúc phải sau bắt đầu', không phải lỗi khung giờ")
    void kiemTraHaiMocBang2200() {
        assertEquals(LOI_KET_THUC, GioHop.kiemTra(ngayMai(), gio(22, 0), gio(22, 0)));
    }

    @Test
    @DisplayName("kiemTra: biên - 30 phút (dưới mức tối thiểu 60 phút) bị từ chối")
    void kiemTra30PhutQuaNgan() {
        assertEquals(LOI_TOI_THIEU, GioHop.kiemTra(ngayMai(), gio(9, 0), gio(9, 30)));
    }

    @Test
    @DisplayName("kiemTra: biên - 90 phút hợp lệ (lớn hơn mức tối thiểu 60 phút)")
    void kiemTra90PhutHopLe() {
        assertNull(GioHop.kiemTra(ngayMai(), gio(9, 0), gio(10, 30)));
    }

    // ===================== kiemTra: ngày hôm nay (phụ thuộc giờ chạy test) =====================
    // Hàm dùng LocalDate.now() và LocalTime.now(), nên các test dưới đây tự bỏ qua (skip)
    // khi giờ chạy không phù hợp. Mỗi cặp phủ hai phía nên lúc nào cũng có một test chạy.

    @Test
    @DisplayName("kiemTra: hôm nay, bây giờ còn trước 07:00 thì họp 07:00-08:00 hợp lệ")
    void kiemTraHomNayTruocGioMo() {
        LocalTime bay = LocalTime.now();
        assumeTrue(bay.isBefore(gio(6, 58)), "chỉ chạy khi đang trước 06:58");
        assertNull(GioHop.kiemTra(LocalDate.now(), gio(7, 0), gio(8, 0)));
    }

    @Test
    @DisplayName("kiemTra: hôm nay, giờ bắt đầu 07:00 đã qua thì bị từ chối")
    void kiemTraHomNayDaQuaGio() {
        assumeTrue(LocalTime.now().isAfter(gio(7, 2)), "chỉ chạy khi đã sau 07:02");
        assertEquals(LOI_QUA_KHU_HOM_NAY, GioHop.kiemTra(LocalDate.now(), gio(7, 0), gio(8, 0)));
    }

    @Test
    @DisplayName("kiemTra: hôm nay, bây giờ còn trước 20:58 thì họp 21:00-22:00 hợp lệ")
    void kiemTraHomNayConGioTuongLai() {
        assumeTrue(LocalTime.now().isBefore(gio(20, 58)), "chỉ chạy khi đang trước 20:58");
        assertNull(GioHop.kiemTra(LocalDate.now(), gio(21, 0), gio(22, 0)));
    }

    @Test
    @DisplayName("kiemTra: hôm nay, bây giờ đã qua 21:02 thì họp 21:00-22:00 bị từ chối")
    void kiemTraHomNayQua2100() {
        assumeTrue(LocalTime.now().isAfter(gio(21, 2)), "chỉ chạy khi đã sau 21:02");
        assertEquals(LOI_QUA_KHU_HOM_NAY, GioHop.kiemTra(LocalDate.now(), gio(21, 0), gio(22, 0)));
    }

    // ===================== soBlock =====================

    private static LocalDateTime luc(int h, int m) {
        return LocalDateTime.of(2030, 1, 15, h, m);
    }

    @Test
    @DisplayName("soBlock: tham số null trả về 0")
    void soBlockNull() {
        assertEquals(0, GioHop.soBlock(null, luc(10, 0)));
        assertEquals(0, GioHop.soBlock(luc(9, 0), null));
        assertEquals(0, GioHop.soBlock(null, null));
    }

    @Test
    @DisplayName("soBlock: biên - kết thúc bằng bắt đầu trả về 0")
    void soBlockBangNhau() {
        assertEquals(0, GioHop.soBlock(luc(9, 0), luc(9, 0)));
    }

    @Test
    @DisplayName("soBlock: kết thúc trước bắt đầu trả về 0")
    void soBlockNguocThuTu() {
        assertEquals(0, GioHop.soBlock(luc(10, 0), luc(9, 0)));
    }

    @Test
    @DisplayName("soBlock: biên - 1 phút làm tròn lên 1 block")
    void soBlock1Phut() {
        assertEquals(1, GioHop.soBlock(luc(9, 0), luc(9, 1)));
    }

    @Test
    @DisplayName("soBlock: biên - 29, 30, 31 phút = 1, 1, 2 block")
    void soBlockBien30Phut() {
        assertEquals(1, GioHop.soBlock(luc(9, 0), luc(9, 29)));
        assertEquals(1, GioHop.soBlock(luc(9, 0), luc(9, 30)));
        assertEquals(2, GioHop.soBlock(luc(9, 0), luc(9, 31)));
    }

    @Test
    @DisplayName("soBlock: 60, 90 phút = 2, 3 block")
    void soBlock60Va90Phut() {
        assertEquals(2, GioHop.soBlock(luc(9, 0), luc(10, 0)));
        assertEquals(3, GioHop.soBlock(luc(9, 0), luc(10, 30)));
    }

    @Test
    @DisplayName("soBlock: cả khung 07:00-22:00 (15 giờ) = 30 block")
    void soBlockCaKhungGio() {
        assertEquals(30, GioHop.soBlock(luc(7, 0), luc(22, 0)));
    }

    @Test
    @DisplayName("soBlock: qua nửa đêm 23:30 đến 00:30 hôm sau (60 phút) = 2 block")
    void soBlockQuaNuaDem() {
        LocalDateTime batDau = LocalDateTime.of(2030, 1, 15, 23, 30);
        LocalDateTime ketThuc = LocalDateTime.of(2030, 1, 16, 0, 30);
        assertEquals(2, GioHop.soBlock(batDau, ketThuc));
    }

    @Test
    @DisplayName("soBlock: ghi nhận hành vi hiện tại - chênh lệch dưới 1 phút (59 giây) trả về 0")
    void soBlockDuoi1Phut() {
        LocalDateTime batDau = LocalDateTime.of(2030, 1, 15, 9, 0, 0);
        assertEquals(0, GioHop.soBlock(batDau, batDau.plusSeconds(59)));
    }

    // ===================== tienPhong =====================

    @Test
    @DisplayName("tienPhong: đơn giá tính theo giờ, mỗi block là nửa giờ (2 block = 1 giờ)")
    void tienPhongMoiBlockNuaGio() {
        assertEquals(200000L, GioHop.tienPhong(200000L, 2));
        assertEquals(300000L, GioHop.tienPhong(200000L, 3));
        assertEquals(100000L, GioHop.tienPhong(200000L, 1));
    }

    @Test
    @DisplayName("tienPhong: 0 block là 0 đồng")
    void tienPhong0Block() {
        assertEquals(0L, GioHop.tienPhong(200000L, 0));
    }

    @Test
    @DisplayName("tienPhong: đơn giá 0 là 0 đồng")
    void tienPhongDonGia0() {
        assertEquals(0L, GioHop.tienPhong(0L, 4));
    }

    @Test
    @DisplayName("tienPhong: cả khung 30 block x 400.000 đ/giờ = 6.000.000 đ")
    void tienPhongCaKhung() {
        assertEquals(6_000_000L, GioHop.tienPhong(400000L, 30));
    }

    @Test
    @DisplayName("tienPhong: ghi nhận hành vi hiện tại - tiền lẻ bị cắt (làm tròn xuống) khi đơn giá lẻ")
    void tienPhongTienLeBiCat() {
        // 1 block x 100001 / 2 = 50000,5 nhưng phép chia số nguyên cho 50000
        assertEquals(50000L, GioHop.tienPhong(100001L, 1));
    }

    @Test
    @DisplayName("tienPhong: số lớn không tràn số (long)")
    void tienPhongSoLon() {
        assertEquals(1_000_000_000_000L, GioHop.tienPhong(1_000_000_000_000L, 2));
    }

    // ===================== phối hợp soBlock + tienPhong =====================

    @Test
    @DisplayName("Phối hợp: họp 09:00-10:30 phòng 200.000 đ/giờ = 3 block = 300.000 đ")
    void hop90PhutPhong200k() {
        int block = GioHop.soBlock(luc(9, 0), luc(10, 30));
        assertEquals(300000L, GioHop.tienPhong(200000L, block));
    }

    @Test
    @DisplayName("Hằng số của GioHop: mở 07:00, đóng 22:00, block 30 phút, tối thiểu 60 phút")
    void hangSoGioHop() {
        assertEquals(7, GioHop.GIO_MO);
        assertEquals(22, GioHop.GIO_DONG);
        assertEquals(30, GioHop.BLOCK_PHUT);
        assertEquals(60, GioHop.TOI_THIEU_PHUT);
    }
}
