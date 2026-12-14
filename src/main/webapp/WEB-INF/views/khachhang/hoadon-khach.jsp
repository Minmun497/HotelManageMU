<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Hóa đơn của tôi</title></head>
<body>
    <h2>Chi tiết hóa đơn</h2>

    <c:if test="${not empty loi}">
        <p style="color:red"><c:out value="${loi}"/></p>
    </c:if>

    <c:if test="${empty loi}">
        <p>Mã đơn: <b>#<c:out value="${booking.id}"/></b> &nbsp; Hóa đơn: <b>#<c:out value="${hoaDon.id}"/></b></p>
        <p>Phòng: <b><c:out value="${booking.soPhong}"/></b> &nbsp;
           Ngày đến: <c:out value="${booking.ngayDenHienThi}"/> &nbsp;
           Ngày đi: <c:out value="${booking.ngayDiHienThi}"/></p>
        <p>Ngày lập hóa đơn: <c:out value="${hoaDon.ngayTaoHienThi}"/></p>
        <p>Trạng thái thanh toán: <b><c:out value="${hoaDon.daThanhToan ? 'Đã thanh toán' : 'Chưa thanh toán'}"/></b>
            <c:if test="${hoaDon.daThanhToan && not empty hoaDon.phuongThucHienThi}">
                (<c:out value="${hoaDon.phuongThucHienThi}"/>)
            </c:if></p>

        <h3>Tiền phòng</h3>
        <table border="1" cellpadding="6">
            <tr><th>Phòng</th><th>Từ ngày</th><th>Đến ngày</th><th>Số đêm</th><th>Đơn giá</th><th>Thành tiền</th></tr>
            <c:forEach var="r" items="${doanO}">
                <tr>
                    <td><c:out value="${r.soPhong}"/></td>
                    <td><c:out value="${r.tuNgayHienThi}"/></td>
                    <td><c:out value="${r.denNgayHienThi}"/></td>
                    <td>
                        <c:choose>
                            <c:when test="${r.theoGio}">${r.soBlock} block (30 phút)</c:when>
                            <c:otherwise>${r.soDem}</c:otherwise>
                        </c:choose>
                    </td>
                    <td>${r.donGia}<c:if test="${r.theoGio}">/giờ</c:if></td>
                    <td>${r.thanhTien}</td>
                </tr>
            </c:forEach>
            <tr><td colspan="5"><b>Cộng tiền phòng</b></td><td><b>${tienPhong}</b></td></tr>
        </table>

        <h3>Dịch vụ đã dùng</h3>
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
                        <td><c:out value="${u.ngaySuDung}"/></td>
                    </tr>
                </c:forEach>
                <tr><td colspan="3"><b>Cộng dịch vụ</b></td><td colspan="2"><b>${tienDichVu}</b></td></tr>
            </table>
        </c:if>

        <h3>Tổng kết</h3>
        <table border="1" cellpadding="6">
            <tr><td>Tiền phòng</td><td>${tienPhong}</td></tr>
            <tr><td>Dịch vụ</td><td>${tienDichVu}</td></tr>
            <tr><td>Tổng cộng</td><td>${tong}</td></tr>
            <tr><td>Giảm giá</td><td>- ${hoaDon.giamGia}</td></tr>
            <tr><td>Tiền cọc</td><td>- ${booking.tienCoc}</td></tr>
            <tr><td><b><c:out value="${conLai >= 0 ? 'Khách cần thanh toán' : 'Hoàn lại cho khách'}"/></b></td>
                <td><b>${conLai >= 0 ? conLai : -conLai}</b></td></tr>
        </table>
    </c:if>

    <p><a href="${pageContext.request.contextPath}/khach/datphong">&laquo; Quay lại</a></p>
</body>
</html>
