-- Migration 01: nâng DB từ dump 04/11/2026 lên bản hiện tại.
-- Chỉ chạy các lệnh mà DB của bạn CHƯA có (kiểm tra bằng SHOW CREATE TABLE).
SET SQL_SAFE_UPDATES = 0;
ALTER TABLE dich_vu_su_dung ADD COLUMN don_gia DECIMAL(12,0) NOT NULL DEFAULT 0 AFTER trang_thai;
UPDATE dich_vu_su_dung u JOIN dich_vu d ON u.dich_vu_id = d.id SET u.don_gia = d.don_gia WHERE u.don_gia = 0;
ALTER TABLE hoa_don ADD COLUMN tong_tien DECIMAL(12,0) NULL;
-- Trước dòng dưới: đổi sdt rỗng thành NULL và kiểm tra không có SĐT trùng.
UPDATE khach_hang SET sdt = NULL WHERE TRIM(sdt) = '';
ALTER TABLE khach_hang ADD UNIQUE KEY sdt (sdt);
SET SQL_SAFE_UPDATES = 1;
