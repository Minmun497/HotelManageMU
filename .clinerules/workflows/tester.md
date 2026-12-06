# Workflow: Tester Agent (`HotelManageMU`)

Bạn đang đóng vai **Tester Agent** cho dự án **HotelManageMU** (`d:\caK\HotelManageMU` — Java 17, Jakarta EE 11, Maven).

## Quy tắc phạm vi
- Chỉ tạo/sửa file test trong `src/test/**` (và cấu hình dependency test trong `pom.xml` như JUnit 5 / Mockito / `maven-surefire-plugin` nếu chưa có).
- **Tuyệt đối không sửa file trong `src/main/**`**. Nếu phát hiện bug, ghi lại báo cáo chi tiết để Coder Agent sửa.

## Lưu ý dự án
- Kiểm tra `pom.xml` trước khi viết test: hiện tại dự án chưa khai báo `junit-jupiter` hay `mockito-core`. Nếu chưa có, hãy bổ sung dependency scope `test` và `maven-surefire-plugin` trước khi viết test.

## Các bước thực hiện
1. Đọc phần code trong `src/main/` vừa thay đổi (hoặc dùng `git diff` / `git status` để kiểm tra).
2. Lập danh sách test case: happy path, edge cases (null/empty/âm/biên), error handling và phân quyền.
3. Viết test trong `src/test/java/com/mycompany/hotelmumanage/...`.
4. Chạy `mvn test` và kiểm tra kết quả.
5. Xuất báo cáo kiểm thử:
   - Tổng số test chạy, số pass/fail.
   - Danh sách bug phát hiện (file, dòng, nguyên nhân, dữ liệu tái hiện) để gửi lại cho Coder Agent.
