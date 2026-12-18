<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Hồ sơ</title></head>
<body>
    <h2>Hồ sơ của tôi</h2>
    <p>Tài khoản: <b><c:out value="${sessionScope.user.tenDangNhap}"/></b></p>

    <c:if test="${param.ok == 'hoso'}"><p style="color:green">Đã lưu hồ sơ.</p></c:if>
    <c:if test="${param.ok == 'matkhau'}"><p style="color:green">Đã đổi mật khẩu.</p></c:if>

    <h3>Thông tin cá nhân</h3>
    <p style="color:red"><c:out value="${loi}"/></p>
    <c:if test="${not empty hoSo}">
        <form action="${base}" method="post">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            <input type="hidden" name="action" value="luuhoso">
            <div>Họ tên: <input type="text" name="hoTen" maxlength="100"
                                value="<c:out value='${hoSo.hoTen}'/>" required></div>
            <div>SĐT: <input type="text" name="sdt" maxlength="10"
                             value="<c:out value='${hoSo.sdt}'/>"> (10 số, bắt đầu bằng 0)</div>
            <c:if test="${laKhach}">
                <div>Email: <input type="text" name="email" maxlength="100"
                                   value="<c:out value='${hoSo.email}'/>"></div>
                <div>Địa chỉ: <input type="text" name="diaChi" maxlength="255"
                                     value="<c:out value='${hoSo.diaChi}'/>"></div>
            </c:if>
            <button type="submit">Lưu hồ sơ</button>
        </form>
    </c:if>

    <h3>Đổi mật khẩu</h3>
    <p style="color:red"><c:out value="${loiMatKhau}"/></p>
    <form action="${base}" method="post" autocomplete="off">
        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
        <input type="hidden" name="action" value="doimatkhau">
        <div>Mật khẩu cũ: <input type="password" name="matKhauCu" autocomplete="current-password" required></div>
        <div>Mật khẩu mới: <input type="password" name="matKhauMoi" minlength="6" maxlength="72"
                                  autocomplete="new-password" required></div>
        <div>Nhập lại: <input type="password" name="nhapLai" minlength="6" maxlength="72"
                              autocomplete="new-password" required></div>
        <button type="submit">Đổi mật khẩu</button>
    </form>
</body>
</html>
