<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Nhân viên</title></head>
<body>
    <h2>Nhân viên và tài khoản</h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <a href="${pageContext.request.contextPath}/quanly/nhanvien?action=them">+ Thêm lễ tân</a>
    <table border="1" cellpadding="6">
        <tr>
            <th>ID</th><th>Họ tên</th><th>SĐT</th><th>Chức vụ</th>
            <th>Tên đăng nhập</th><th>Vai trò</th><th>Tài khoản</th><th></th>
        </tr>
        <c:forEach var="n" items="${dsNhanVien}">
            <tr>
                <td>${n.id}</td>
                <td><c:out value="${n.hoTen}"/></td>
                <td><c:out value="${n.sdt}"/></td>
                <td><c:out value="${n.chucVu}"/></td>
                <td><c:out value="${n.tenDangNhap}"/></td>
                <td>${n.vaiTro}</td>
                <td>${n.trangThai == 'KHOA' ? 'Đã khóa' : 'Hoạt động'}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/quanly/nhanvien?action=sua&id=${n.id}">Sửa</a>

                    <%-- Khóa / mở tài khoản (không hiện nút khóa cho chính mình) --%>
                    <c:if test="${n.taiKhoanId != sessionScope.user.id}">
                        <form action="${pageContext.request.contextPath}/quanly/nhanvien" method="post" style="display:inline">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="action" value="doitrangthai">
                            <input type="hidden" name="id" value="${n.id}">
                            <input type="hidden" name="trangThai" value="${n.trangThai == 'KHOA' ? 'HOAT_DONG' : 'KHOA'}">
                            <button type="submit">${n.trangThai == 'KHOA' ? 'Mở khóa' : 'Khóa'}</button>
                        </form>
                    </c:if>

                    <%-- Đặt lại mật khẩu: chỉ cho lễ tân --%>
                    <c:if test="${n.vaiTro == 'LE_TAN'}">
                        <form action="${pageContext.request.contextPath}/quanly/nhanvien" method="post" style="display:inline">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="action" value="datlaimatkhau">
                            <input type="hidden" name="id" value="${n.id}">
                            <input type="password" name="matKhauMoi" placeholder="Mật khẩu mới" minlength="6" maxlength="72" required autocomplete="new-password">
                            <button type="submit">Đặt lại mật khẩu</button>
                        </form>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty dsNhanVien}">
            <tr><td colspan="8">Chưa có nhân viên nào.</td></tr>
        </c:if>
    </table>
</body>
</html>
