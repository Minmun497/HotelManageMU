<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Thiết bị</title></head>
<body>
    <h2>${empty thietBi || thietBi.id == 0 ? 'Thêm' : 'Sửa'} thiết bị</h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <form action="${pageContext.request.contextPath}/quanly/thietbi" method="post">
        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
        <input type="hidden" name="action" value="luu">
        <input type="hidden" name="id" value="${thietBi.id == 0 ? '' : thietBi.id}">
        <div>Tên thiết bị: <input type="text" name="tenThietBi" maxlength="100"
                                   value="<c:out value='${thietBi.tenThietBi}'/>" required></div>
        <div>Loại: <input type="text" name="loai" maxlength="50"
                          value="<c:out value='${thietBi.loai}'/>"></div>
        <c:choose>
            <c:when test="${donGiaNhap != null}">
                <c:set var="giaHienThi" value="${donGiaNhap}"/>
            </c:when>
            <c:when test="${not empty thietBi}">
                <c:set var="giaHienThi" value="${thietBi.donGia}"/>
            </c:when>
            <c:otherwise>
                <c:set var="giaHienThi" value=""/>
            </c:otherwise>
        </c:choose>
        <div>Giá đền bù (VNĐ): <input type="text" name="donGia" inputmode="numeric"
                                        value="<c:out value='${giaHienThi}'/>" required></div>
        <div>Mô tả:<br>
            <textarea name="moTa" rows="3" cols="40" maxlength="255"><c:out value="${thietBi.moTa}"/></textarea>
        </div>
        <button type="submit">Lưu</button>
        <a href="${pageContext.request.contextPath}/quanly/thietbi">Hủy</a>
    </form>
</body>
</html>
