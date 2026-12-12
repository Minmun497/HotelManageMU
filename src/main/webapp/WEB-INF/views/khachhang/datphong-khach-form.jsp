<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Gửi yêu cầu đặt phòng</title></head>
<body>
    <h2>Gửi yêu cầu đặt phòng</h2>
    <p style="color:red"><c:out value="${loi}"/></p>

    <form action="${pageContext.request.contextPath}/khach/datphong" method="post">
        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
        <input type="hidden" name="action" value="dat">
        <div>
            Loại phòng:
            <select name="loaiPhongId" required>
                <option value="0">-- Chọn loại phòng --</option>
                <c:forEach var="loai" items="${dsLoaiPhong}">
                    <option value="${loai.id}" ${loaiChon == loai.id ? 'selected' : ''}>
                        <c:out value="${loai.tenLoai}"/> - <c:out value="${loai.donGia}"/> đ/đêm (tối đa <c:out value="${loai.sucChua}"/> người)
                    </option>
                </c:forEach>
            </select>
        </div>
        <div>
            Ngày đến: <input type="date" name="ngayDen" value="<c:out value='${ngayDenNhap}'/>" required>
        </div>
        <div>
            Ngày đi: <input type="date" name="ngayDi" value="<c:out value='${ngayDiNhap}'/>" required>
        </div>
        <button type="submit">Gửi yêu cầu</button>
        <a href="${pageContext.request.contextPath}/khach/datphong">Quay lại</a>
    </form>
</body>
</html>