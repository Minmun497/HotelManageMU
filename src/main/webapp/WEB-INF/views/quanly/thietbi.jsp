<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Thiết bị</title></head>
<body>
    <h2>Danh mục thiết bị</h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <a href="${pageContext.request.contextPath}/quanly/thietbi?action=them">+ Thêm thiết bị</a>
    <table border="1" cellpadding="6">
        <tr><th>ID</th><th>Tên thiết bị</th><th>Loại</th><th>Giá đền bù</th><th>Mô tả</th><th></th></tr>
        <c:forEach var="t" items="${dsThietBi}">
            <tr>
                <td>${t.id}</td>
                <td><c:out value="${t.tenThietBi}"/></td>
                <td><c:out value="${t.loai}"/></td>
                <td><fmt:formatNumber value="${t.donGia}" pattern="#,##0"/> đ</td>
                <td><c:out value="${t.moTa}"/></td>
                <td>
                    <a href="${pageContext.request.contextPath}/quanly/thietbi?action=sua&id=${t.id}">Sửa</a>
                    <form action="${pageContext.request.contextPath}/quanly/thietbi" method="post" style="display:inline"
                          onsubmit="return confirm('Xóa thiết bị này?')">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="xoa">
                        <input type="hidden" name="id" value="${t.id}">
                        <button type="submit">Xóa</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
