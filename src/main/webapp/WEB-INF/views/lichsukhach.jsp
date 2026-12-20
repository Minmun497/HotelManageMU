<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Lịch sử lưu trú</title></head>
<body>
    <h2>Lịch sử lưu trú</h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <p><a href="${timKhachUrl}">&larr; Về trang tìm khách</a></p>

    <c:if test="${not empty khach}">
        <p>
            Khách: <b><c:out value="${khach.hoTen}"/></b>
            | SĐT: <c:out value="${khach.sdt}"/>
            | CCCD: <c:out value="${khach.cccd}"/>
        </p>

        <c:if test="${empty dsLichSu}">
            <p>Khách này chưa có lịch sử lưu trú.</p>
        </c:if>
        <c:if test="${not empty dsLichSu}">
            <table border="1" cellpadding="6">
                <tr><th>Mã đơn</th><th>Phòng</th><th>Ngày đến</th><th>Ngày đi</th><th>Trạng thái</th><th>Hóa đơn</th></tr>
                <c:forEach var="s" items="${dsLichSu}">
                    <tr>
                        <td>${s.datPhongId}</td>
                        <td><c:out value="${s.soPhong}"/></td>
                        <td>${s.ngayDenHienThi}</td>
                        <td>${s.ngayDiHienThi}</td>
                        <td>${s.trangThaiHienThi}</td>
                        <td>
                            ${s.hoaDonHienThi}
                            <c:if test="${s.coTheXemHoaDon}">
                                - <a href="${hoaDonUrl}?datPhongId=${s.datPhongId}">Xem hóa đơn</a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>
    </c:if>
</body>
</html>
