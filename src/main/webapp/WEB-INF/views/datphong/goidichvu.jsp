<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Gọi dịch vụ</title></head>
<body>
    <h2>Gọi dịch vụ cho phòng đang ở</h2>
    <p style="color:red">${loi}</p>
    <p style="color:green">${param.ok == '1' ? 'Đã cập nhật dịch vụ' : ''}</p>

    <form action="${base}" method="get">
        Phòng đang có khách:
        <select name="datPhongId">
            <option value="">-- Chọn --</option>
            <c:forEach var="b" items="${dsDangO}">
                <option value="${b.id}" ${booking.id == b.id ? 'selected' : ''}>Phòng ${b.soPhong} - <c:out value="${b.tenKhach}"/></option>
            </c:forEach>
        </select>
        <button type="submit">Chọn</button>
    </form>

    <c:if test="${booking != null}">
        <h3>Phòng ${booking.soPhong} - <c:out value="${booking.tenKhach}"/></h3>

        <form action="${base}" method="post">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            <input type="hidden" name="action" value="them">
            <input type="hidden" name="datPhongId" value="${booking.id}">
            Dịch vụ:
            <select name="dichVuId">
                <option value="0">-- Chọn dịch vụ --</option>
                <c:forEach var="v" items="${dsDichVu}">
                    <option value="${v.id}" ${dichVuChon == v.id ? 'selected' : ''}><c:out value="${v.tenDichVu}"/> (${v.donGia})</option>
                </c:forEach>
            </select>
            Số lượng: <input type="text" name="soLuong" size="4" value="<c:out value='${empty soLuongNhap ? 1 : soLuongNhap}'/>">
            Ghi chú: <input type="text" name="ghiChu" value="<c:out value='${ghiChuNhap}'/>">
            <button type="submit">Thêm</button>
        </form>

        <h3>Dịch vụ đã gọi</h3>
        <c:if test="${empty dsSuDung}"><p>Chưa gọi dịch vụ nào.</p></c:if>
        <c:if test="${not empty dsSuDung}">
            <table border="1" cellpadding="6">
                <tr><th>Dịch vụ</th><th>Số lượng</th><th>Đơn giá</th><th>Thành tiền</th><th>Ngày</th><th>Ghi chú</th><th></th></tr>
                <c:forEach var="u" items="${dsSuDung}">
                    <tr>
                        <td><c:out value="${u.tenDichVu}"/></td>
                        <td>${u.soLuong}</td>
                        <td>${u.donGia}</td>
                        <td>${u.thanhTien}</td>
                        <td>${u.ngaySuDung}</td>
                        <td><c:out value="${u.ghiChu}"/></td>
                        <td>
                            <form action="${base}" method="post" style="display:inline"
                                  onsubmit="return confirm('Xóa dòng này?')">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="xoa">
                                <input type="hidden" name="datPhongId" value="${booking.id}">
                                <input type="hidden" name="id" value="${u.id}">
                                <button type="submit">Xóa</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <tr><td colspan="3"><b>Tổng dịch vụ</b></td><td colspan="4"><b>${tongDichVu}</b></td></tr>
            </table>
        </c:if>
    </c:if>
</body>
</html>