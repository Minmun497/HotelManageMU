<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Danh sách hóa đơn</title></head>
<body>
    <h2>Danh sách hóa đơn</h2>
    <p style="color:red"><c:out value="${loi}"/></p>

    <%-- Bộ lọc dùng GET vì chỉ đọc dữ liệu --%>
    <form action="${base}" method="get">
        Trạng thái:
        <select name="trangThai">
            <option value="">Tất cả</option>
            <option value="CHUA_THANH_TOAN" ${trangThai == 'CHUA_THANH_TOAN' ? 'selected' : ''}>Chưa thanh toán</option>
            <option value="DA_THANH_TOAN" ${trangThai == 'DA_THANH_TOAN' ? 'selected' : ''}>Đã thanh toán</option>
        </select>
        Từ ngày: <input type="date" name="tuNgay" value="<c:out value='${tuNgay}'/>">
        Đến ngày: <input type="date" name="denNgay" value="<c:out value='${denNgay}'/>">
        <button type="submit">Lọc</button>
        <a href="${base}">Xóa lọc</a>
    </form>

    <c:if test="${empty loi}">
        <c:if test="${quaGioiHan}">
            <p>Chỉ hiện ${toiDa} hóa đơn mới nhất. Hãy lọc theo ngày để xem thêm.</p>
        </c:if>
        <table border="1" cellpadding="6">
            <tr>
                <th>Hóa đơn</th><th>Đơn</th><th>Khách</th><th>Phòng</th>
                <th>Tổng tiền</th><th>Phương thức</th><th>Ngày tạo</th><th></th>
            </tr>
            <c:forEach var="h" items="${dsHoaDon}">
                <tr>
                    <td>#${h.id}</td>
                    <td>#${h.datPhongId}</td>
                    <td>
                        <c:out value="${h.tenKhach}"/>
                        <c:if test="${not empty h.sdtKhach}"><br><small><c:out value="${h.sdtKhach}"/></small></c:if>
                    </td>
                    <td><c:out value="${h.soPhong}"/></td>
                    <td>
                        <c:choose>
                            <c:when test="${h.daThanhToan && h.tongTien != null}">
                                <fmt:formatNumber value="${h.tongTien}" pattern="#,##0"/> đ
                            </c:when>
                            <c:when test="${h.daThanhToan}">-</c:when>
                            <c:otherwise>Chưa thanh toán</c:otherwise>
                        </c:choose>
                    </td>
                    <td>${h.phuongThucHienThi}</td>
                    <td>${h.ngayTaoHienThi}</td>
                    <td>
                        <a href="${hoaDonUrl}?datPhongId=${h.datPhongId}">Xem chi tiết</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty dsHoaDon}">
                <tr><td colspan="8">Không có hóa đơn nào.</td></tr>
            </c:if>
        </table>
    </c:if>
</body>
</html>
