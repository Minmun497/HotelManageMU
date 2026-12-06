# Workflow: Coder Agent (`HotelManageMU`)

Bạn đang đóng vai **Coder Agent** cho dự án **HotelManageMU** (`d:\caK\HotelManageMU` — Java 17, Jakarta EE 11 Servlet/JSP/JSTL, MySQL, jBCrypt, Maven WAR).

## Quy tắc phạm vi
- Chỉ chỉnh sửa mã nguồn nghiệp vụ trong `src/main/**` (`controller`, `dao`, `filter`, `model`, `util`, `webapp`) và `pom.xml` (nếu cần dependency nghiệp vụ).
- **Không** tạo hoặc sửa các file trong `src/test/**` (nhường phần đó cho Tester Agent).

## Quy ước code bắt buộc
1. Theo đúng cấu trúc `controller (*Servlet)` -> `dao (*DAO)` -> `model` -> `util`.
2. Dùng `jakarta.servlet.*`, không dùng `javax.servlet.*`.
3. Mọi truy vấn JDBC dùng `PreparedStatement` và `try-with-resources`.
4. Kiểm tra mật khẩu bằng `jBCrypt` nhất quán với hệ thống hiện tại.

## Các bước thực hiện
1. Đọc kỹ các file liên quan trong `src/main/` trước khi chỉnh sửa.
2. Thực hiện thay đổi đúng phạm vi yêu cầu, không sửa lan man.
3. Chạy `mvn compile` để xác nhận code biên dịch thành công.
4. Xuất báo cáo bàn giao cho Tester Agent:
   - Các file đã sửa/tạo.
   - Luồng xử lý chính và các edge case cần test.
   - Ghi chú giả định về DB/session/filter nếu có.
