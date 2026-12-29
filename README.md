# HotelMUManage - Web quản lý khách sạn

## Công nghệ
Java 17, Maven (war), Tomcat 11, Servlet + JSP + JSTL 3.0, JDBC thuần, MySQL, jBCrypt.
Luồng xử lý: Servlet → DAO → MySQL.

## Cài đặt
1. Tạo database trống (MySQL Workbench):
   ```sql
   CREATE DATABASE hotelmanagemu CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
2. Nạp dữ liệu bằng Command Prompt, tại thư mục dự án. Chỉ chạy trên database trống vì `schema.sql` xóa bảng cũ.
   ```
   mysql -u root -p --default-character-set=utf8mb4 hotelmanagemu < database\schema.sql
   mysql -u root -p --default-character-set=utf8mb4 hotelmanagemu < database\seed.sql
   ```
   Nếu máy không nhận lệnh `mysql`, dùng đường dẫn đầy đủ tới `mysql.exe` trong thư mục `bin` của MySQL Server.
3. Sao chép `src/main/resources/db.properties.example` thành `db.properties`, điền tài khoản MySQL.
4. Mở bằng NetBeans, chọn Clean and Build rồi Run trên Tomcat 11.
5. Truy cập `http://localhost:8080/HotelMUManage/login`.

## Tài khoản mẫu
| Vai trò | Tên đăng nhập | Mật khẩu |
|---|---|---|
| Quản lý | `quanly` | `123456` |
| Lễ tân | `letan01` | `123456` |
| Khách hàng | tự đăng ký tại `/register` | |

## Chức năng
- **Quản lý:** toàn bộ chức năng của lễ tân, thêm quản lý loại phòng, phòng, danh mục dịch vụ, thiết bị và giá đền bù, nhân viên, dashboard và báo cáo doanh thu.
- **Lễ tân:** khách hàng, đặt phòng, nhận/trả phòng, gia hạn và chuyển phòng, phòng họp theo giờ, xem danh mục và gọi dịch vụ, hóa đơn, thanh toán, in hóa đơn, sơ đồ phòng, kiểm kê thiết bị và ghi đền bù.
- **Khách hàng:** đăng ký, xem phòng trống, gửi yêu cầu đặt phòng, xem và hủy đơn chờ xác nhận, xem hóa đơn, sửa hồ sơ.

## Quy tắc nghiệp vụ chính
- Phòng qua đêm: nhận 14:00, trả 12:00, tối thiểu 1 đêm cho cả đơn.
- Phòng họp: 07:00-22:00, tính theo block 30 phút, tối thiểu 60 phút.
- Doanh thu = tiền phòng + dịch vụ − giảm giá (không trừ cọc), chỉ tính hóa đơn đã thanh toán, theo ngày tạo hóa đơn.

- Chỉ nhận phòng được trong khoảng ngày đặt (phòng họp: đúng ngày họp).
- Tiền dịch vụ tính theo giá tại lúc gọi, đổi giá sau không ảnh hưởng đơn cũ.

## Đền bù thiết bị
- Quản lý đặt giá đền bù cho từng thiết bị. Quản lý và lễ tân ghi thiết bị khách làm hỏng ở trang kiểm kê, khi khách đang ở hoặc đã trả mà chưa thanh toán; giá không sửa được lúc ghi.
- Hóa đơn có mục đền bù riêng. Tiền đền không tính vào doanh thu, và giảm giá không áp lên tiền đền.

## Giới hạn đã biết
- Không có unit test.
- Gọi dịch vụ mới hỗ trợ loại dịch vụ phòng.
- Xóa biên bản đền bù đưa thiết bị về tình trạng tốt, kể cả khi đã hỏng từ trước.
- Đặt phòng trong ngày, dù muộn, vẫn tính đủ 1 đêm.
- Kiểm kê của đơn đã trả từ trước vẫn sửa được thiết bị của phòng đang có khách khác.
- Tài khoản bị khóa khi đang đăng nhập vẫn dùng được đến hết phiên.
- Phòng có khách quá hạn chưa trả vẫn có thể được đặt, lễ tân cần gia hạn hoặc trả phòng trước.
- Hiệu suất phòng đếm mỗi đoạn ở tối thiểu 1 đêm, nên chuyển phòng trong ngày bị đếm thành 2.
- Chưa có: upload ảnh phòng, đặt spa và đưa đón, phân ca, xuất Excel, khách gửi yêu cầu gia hạn hoặc dịch vụ.
