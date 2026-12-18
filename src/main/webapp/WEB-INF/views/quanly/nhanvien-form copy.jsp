<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Nhân viên</title></head>
<body>
    <c:set var="themMoi" value="${empty nhanVien || nhanVien.id == 0}"/>
    <h2>${themMoi ? 'Thêm lễ tân' : 'Sửa nhân viên'}</h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <form action="${pageContext.request.contextPath}/quanly/nhanvien" method="post" autocomplete="off">
        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
        <input type="hidden" name="action" value="luu">
        <input type="hidden" name="id" value="${themMoi ? '' : nhanVien.id}">

        <c:if test="${themMoi}">
            <div>Tên đăng nhập: <input type="text" name="tenDangNhap" minlength="4" maxlength="50"
                                       value="<c:out value='${nhanVien.tenDangNhap}'/>" required></div>
            <div>Mật khẩu: <input type="password" name="matKhau" minlength="6" maxlength="72"
                                  autocomplete="new-password" required></div>
        </c:if>
        <c:if test="${!themMoi}">
            <div>Tên đăng nhập: <b><c:out value="${nhanVien.tenDangNhap}"/></b> (không sửa được)</div>
        </c:if>

        <div>Họ tên: <input type="text" name="hoTen" maxlength="100"
                            value="<c:out value='${nhanVien.hoTen}'/>" required></div>
        <div>SĐT: <input type="text" name="sdt" maxlength="10"
                         value="<c:out value='${nhanVien.sdt}'/>"> (10 số, bắt đầu bằng 0)</div>
        <div>Chức vụ: <input type="text" name="chucVu" maxlength="50"
                             value="<c:out value='${nhanVien.chucVu}'/>"></div>
        <button type="submit">Lưu</button>
        <a href="${pageContext.request.contextPath}/quanly/nhanvien">Hủy</a>
    </form>
</body>
</html>
