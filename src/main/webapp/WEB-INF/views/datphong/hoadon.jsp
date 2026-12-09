<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Hóa đơn</title></head>
<body>
    <h2>Hóa đơn #${hoaDon.id}</h2>
    <p style="color:red">${loi}</p>
    <p style="color:green">${param.ok == '1' ? 'Đã cập nhật hóa đơn' : ''}</p>

    <p>Khách: <b><c:out value="${booking.tenKhach}"/></b> &nbsp; Phòng đặt: <b>${booking.soPhong}</b></p>
    <p>Đặt từ ${booking.ngayDenHienThi} đến ${booking.ngayDiHienThi} &nbsp; Ngày lập hóa đơn: ${hoaDon.ngayTaoHienThi}</p>
    <p>Trạng thái: <b>${hoaDon.daThanhToan ? 'Đã thanh toán' : 'Chưa thanh toán'}</b>
        <c:if test="${hoaDon.daThanhToan}"> (${hoaDon.phuongThucHienThi})</c:if></p>

    <h3>Tiền phòng</h3>
    <table border="1" cellpadding="6">
        <tr><th>Phòng</th><th>Từ</th><th>Đến</th><th>Số đêm</th><th>Đơn giá</th><th>Thành tiền</th></tr>
        <c:forEach var="r" items="${doanO}">
            <tr>
                <td>${r.soPhong}</td>
                <td>${r.tuNgayHienThi}</td>
                <td>${r.denNgayHienThi}</td>
                <td>${r.soDem}</td>
                <td>${r.donGia}</td>
                <td>${r.thanhTien}</td>
            </tr>
        </c:forEach>
        <tr><td colspan="5"><b>Cộng tiền phòng</b></td><td><b>${tienPhong}</b></td></tr>
    </table>

    <h3>Dịch vụ</h3>
    <c:if test="${empty dsDichVu}"><p>Không sử dụng dịch vụ.</p></c:if>
    <c:if test="${not empty dsDichVu}">
        <table border="1" cellpadding="6">
            <tr><th>Dịch vụ</th><th>Số lượng</th><th>Đơn giá</th><th>Thành tiền</th><th>Ngày</th></tr>
            <c:forEach var="u" items="${dsDichVu}">
                <tr>
                    <td><c:out value="${u.tenDichVu}"/></td>
                    <td>${u.soLuong}</td>
                    <td>${u.donGia}</td>
                    <td>${u.thanhTien}</td>
                    <td>${u.ngaySuDung}</td>
                </tr>
            </c:forEach>
            <tr><td colspan="3"><b>Cộng dịch vụ</b></td><td colspan="2"><b>${tienDichVu}</b></td></tr>
        </table>
    </c:if>

    <h3>Tổng kết</h3>
    <table border="1" cellpadding="6">
        <tr><td>Tiền phòng</td><td>${tienPhong}</td></tr>
        <tr><td>Dịch vụ</td><td>${tienDichVu}</td></tr>
        <tr><td>Giảm giá</td><td>- ${hoaDon.giamGia}</td></tr>
        <tr><td>Đã đặt cọc</td><td>- ${booking.tienCoc}</td></tr>
        <tr><td><b>${conLai >= 0 ? 'Khách cần thanh toán' : 'Hoàn lại cho khách'}</b></td>
            <td><b>${conLai >= 0 ? conLai : -conLai}</b></td></tr>
    </table>

    <c:if test="${not hoaDon.daThanhToan}">
        <h3>Giảm giá</h3>
        <form action="${base}" method="post">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            <input type="hidden" name="action" value="giamgia">
            <input type="hidden" name="datPhongId" value="${booking.id}">
            Số tiền giảm: <input type="text" name="giamGia" value="<c:out value='${empty giamGiaNhap ? hoaDon.giamGia : giamGiaNhap}'/>">
            <button type="submit">Cập nhật</button>
        </form>

        <h3>Thanh toán</h3>
        <form action="${base}" method="post" onsubmit="return confirm('Xác nhận đã thu tiền?')">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            <input type="hidden" name="action" value="thanhtoan">
            <input type="hidden" name="datPhongId" value="${booking.id}">
            Phương thức:
            <select name="phuongThuc">
                <option value="">-- Chọn --</option>
                <option value="TIEN_MAT">Tiền mặt</option>
                <option value="CHUYEN_KHOAN">Chuyển khoản</option>
            </select>
            <button type="submit">Xác nhận đã thanh toán</button>
        </form>
    </c:if>

    <p><a href="${danhSachUrl}">&laquo; Về danh sách đặt phòng</a></p>
</body>
</html>