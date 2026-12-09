<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Phòng</title></head>
<body>
    <h2>${empty phong || phong.id == 0 ? 'Thêm' : 'Sửa'} phòng</h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <form action="${pageContext.request.contextPath}/quanly/phong" method="post">
        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
        <input type="hidden" name="action" value="luu">
        <input type="hidden" name="id" value="${phong.id == 0 ? '' : phong.id}">
        <div>Số phòng: <input type="text" name="soPhong" value="<c:out value='${phong.soPhong}'/>" required></div>
        <div>Tầng: <input type="text" name="tang" value="<c:out value='${not empty tangNhap ? tangNhap : phong.tang}'/>"></div>
        <div>Loại phòng:
            <select name="loaiPhongId">
                <c:forEach var="loai" items="${dsLoaiPhong}">
                    <option value="${loai.id}" ${phong.loaiPhongId == loai.id ? 'selected' : ''}><c:out value="${loai.tenLoai}"/></option>
                </c:forEach>
            </select>
        </div>
        <c:if test="${not empty phong && phong.id > 0}">
            <c:set var="ttHienTai" value="${phong.trangThai}"/>
            <c:set var="ttChon" value="${not empty trangThaiChon ? trangThaiChon : phong.trangThai}"/>
            <c:choose>
                <c:when test="${ttHienTai == 'DANG_O'}">
                    <div>Trạng thái hiện tại: <strong>Đang ở</strong></div>
                </c:when>
                <c:when test="${ttHienTai == 'DANG_DON_DEP'}">
                    <div>Trạng thái hiện tại: <strong>Đang dọn dẹp</strong></div>
                    <div>Đổi trạng thái sang:
                        <select name="trangThai">
                            <option value="" ${empty trangThaiChon ? 'selected' : ''}>-- Giữ nguyên --</option>
                            <option value="TRONG" ${ttChon == 'TRONG' ? 'selected' : ''}>Trống</option>
                            <option value="BAO_TRI" ${ttChon == 'BAO_TRI' ? 'selected' : ''}>Bảo trì</option>
                        </select>
                    </div>
                </c:when>
                <c:otherwise>
                    <div>Trạng thái:
                        <select name="trangThai">
                            <option value="TRONG" ${ttChon == 'TRONG' ? 'selected' : ''}>Trống</option>
                            <option value="BAO_TRI" ${ttChon == 'BAO_TRI' ? 'selected' : ''}>Bảo trì</option>
                        </select>
                    </div>
                </c:otherwise>
            </c:choose>
        </c:if>
        <button type="submit">Lưu</button>
        <a href="${pageContext.request.contextPath}/quanly/phong">Hủy</a>
    </form>
</body>
</html>