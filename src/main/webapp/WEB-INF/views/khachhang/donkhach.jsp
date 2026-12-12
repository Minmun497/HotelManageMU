<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Đơn đặt phòng của tôi</title></head>
<body>
    <h2>Đơn đặt phòng của tôi</h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <c:if test="${param.dat == 'ok'}">
        <p style="color:green">Đã gửi yêu cầu, vui lòng chờ lễ tân xác nhận</p>
    </c:if>
    <p><a href="${base}?action=dat">+ Đặt phòng mới</a></p>

    <c:if test="${empty dsDatPhong}"><p>Chưa có đơn đặt phòng nào.</p></c:if>
    <c:if test="${not empty dsDatPhong}">
        <table border="1" cellpadding="6">
            <tr>
                <th>Mã</th>
                <th>Phòng</th>
                <th>Ngày đến</th>
                <th>Ngày đi</th>
                <th>Tiền cọc</th>
                <th>Trạng thái</th>
                <th></th>
            </tr>
            <c:forEach var="b" items="${dsDatPhong}">
                <tr>
                    <td>${b.id}</td>
                    <td><c:out value="${b.soPhong}"/></td>
                    <td><c:out value="${b.ngayDenHienThi}"/></td>
                    <td><c:out value="${b.ngayDiHienThi}"/></td>
                    <td>${b.tienCoc}</td>
                    <td><c:out value="${b.trangThaiHienThi}"/></td>
                    <td>
                        <c:if test="${b.trangThai == 'CHO_XAC_NHAN'}">
                            <form action="${base}" method="post" style="display:inline"
                                  onsubmit="return confirm('Hủy đơn này?')">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="huy">
                                <input type="hidden" name="id" value="${b.id}">
                                <button type="submit">Hủy đơn</button>
                            </form>
                        </c:if>
                        <c:if test="${b.trangThai == 'DA_TRA_PHONG'}">
                            <a href="${pageContext.request.contextPath}/khach/hoadon?datPhongId=${b.id}">Xem hóa đơn</a>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:if>
</body>
</html>
