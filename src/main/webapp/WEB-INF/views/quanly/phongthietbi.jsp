<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Thiết bị phòng</title></head>
<body>
    <h2>Thiết bị phòng <c:out value="${phong.soPhong}"/></h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <a href="${pageContext.request.contextPath}/quanly/phong">&larr; Về danh sách phòng</a>

    <c:if test="${not empty phong}">
        <c:set var="url" value="${pageContext.request.contextPath}/quanly/phongthietbi"/>

        <h3>Đang có trong phòng</h3>
        <table border="1" cellpadding="6">
            <tr><th>Thiết bị</th><th>Loại</th><th>Số lượng / Tình trạng / Ghi chú</th><th></th></tr>
            <c:forEach var="r" items="${dsThietBiPhong}">
                <tr>
                    <td><c:out value="${r.tenThietBi}"/></td>
                    <td><c:out value="${r.loai}"/></td>
                    <td>
                        <form action="${url}" method="post">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="action" value="sua">
                            <input type="hidden" name="phongId" value="${phong.id}">
                            <input type="hidden" name="id" value="${r.id}">
                            <input type="number" name="soLuong" min="1" value="${r.soLuong}" style="width:60px" required>
                            <select name="tinhTrang">
                                <option value="TOT" ${r.tinhTrang == 'TOT' ? 'selected' : ''}>Tốt</option>
                                <option value="HONG" ${r.tinhTrang == 'HONG' ? 'selected' : ''}>Hỏng</option>
                                <option value="DANG_SUA" ${r.tinhTrang == 'DANG_SUA' ? 'selected' : ''}>Đang sửa</option>
                            </select>
                            <input type="text" name="ghiChu" maxlength="255" value="<c:out value='${r.ghiChu}'/>">
                            <button type="submit">Lưu</button>
                        </form>
                    </td>
                    <td>
                        <form action="${url}" method="post" onsubmit="return confirm('Gỡ thiết bị này khỏi phòng?')">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="action" value="xoa">
                            <input type="hidden" name="phongId" value="${phong.id}">
                            <input type="hidden" name="id" value="${r.id}">
                            <button type="submit">Gỡ</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty dsThietBiPhong}">
                <tr><td colspan="4">Phòng chưa có thiết bị nào.</td></tr>
            </c:if>
        </table>

        <h3>Thêm thiết bị vào phòng</h3>
        <form action="${url}" method="post">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            <input type="hidden" name="action" value="them">
            <input type="hidden" name="phongId" value="${phong.id}">
            <div>Thiết bị:
                <select name="thietBiId" required>
                    <option value="">-- Chọn thiết bị --</option>
                    <c:forEach var="t" items="${dsThietBi}">
                        <option value="${t.id}" ${t.id == thietBiIdNhap ? 'selected' : ''}><c:out value="${t.tenThietBi}"/></option>
                    </c:forEach>
                </select>
            </div>
            <div>Số lượng: <input type="number" name="soLuong" min="1"
                                  value="<c:out value='${empty soLuongNhap ? 1 : soLuongNhap}'/>" required></div>
            <div>Tình trạng:
                <select name="tinhTrang">
                    <option value="TOT" ${tinhTrangNhap == 'TOT' ? 'selected' : ''}>Tốt</option>
                    <option value="HONG" ${tinhTrangNhap == 'HONG' ? 'selected' : ''}>Hỏng</option>
                    <option value="DANG_SUA" ${tinhTrangNhap == 'DANG_SUA' ? 'selected' : ''}>Đang sửa</option>
                </select>
            </div>
            <div>Ghi chú: <input type="text" name="ghiChu" maxlength="255" value="<c:out value='${ghiChuNhap}'/>"></div>
            <button type="submit">Thêm</button>
        </form>
    </c:if>
</body>
</html>
