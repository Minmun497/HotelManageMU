<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Danh sách đặt phòng</title></head>
<body>
    <h2>Danh sách đặt phòng</h2>
    <p style="color:red"><c:out value="${loi}"/></p>
    <c:if test="${not empty phongDeXuat}">
        <div style="border:1px solid #ccc; padding:10px; margin-bottom:10px;">
            <p>Đề xuất chuyển sang phòng <c:out value="${phongDeXuat.soPhong}"/></p>
            <form action="${base}" method="post">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <input type="hidden" name="action" value="giahanchuyen">
                <input type="hidden" name="id" value="<c:out value='${datPhongIdGiaHan}'/>">
                <input type="hidden" name="ngayDiMoi" value="<c:out value='${ngayDiMoiGiaHan}'/>">
                <input type="hidden" name="phongMoiId" value="<c:out value='${phongDeXuat.id}'/>">
                <button type="submit">Xác nhận chuyển phòng và gia hạn</button>
            </form>
        </div>
    </c:if>
    <p style="color:green">${param.dat == 'ok' ? 'Đặt phòng thành công' : ''}</p>

    <form action="${base}" method="get">
        Trạng thái:
        <select name="trangThai">
            <option value="">Tất cả</option>
            <option value="CHO_XAC_NHAN" ${trangThai == 'CHO_XAC_NHAN' ? 'selected' : ''}>Chờ xác nhận</option>
            <option value="DA_XAC_NHAN" ${trangThai == 'DA_XAC_NHAN' ? 'selected' : ''}>Đã xác nhận</option>
            <option value="DA_NHAN_PHONG" ${trangThai == 'DA_NHAN_PHONG' ? 'selected' : ''}>Đã nhận phòng</option>
            <option value="DA_TRA_PHONG" ${trangThai == 'DA_TRA_PHONG' ? 'selected' : ''}>Đã trả phòng</option>
            <option value="HUY" ${trangThai == 'HUY' ? 'selected' : ''}>Đã hủy</option>
        </select>
        <button type="submit">Lọc</button>
        <a href="${timPhongUrl}">+ Đặt phòng mới</a>
    </form>

    <c:if test="${empty dsDatPhong}"><p>Chưa có đặt phòng nào.</p></c:if>
    <c:if test="${not empty dsDatPhong}">
        <table border="1" cellpadding="6">
            <tr><th>ID</th><th>Khách</th><th>Phòng</th><th>Nhận phòng</th><th>Trả phòng</th>
                <th>Tiền cọc</th><th>Trạng thái</th><th>Nguồn</th><th></th></tr>
            <c:forEach var="b" items="${dsDatPhong}">
                <tr>
                    <td>${b.id}</td>
                    <td><c:out value="${b.tenKhach}"/></td>
                    <td><c:out value="${b.soPhong}"/></td>
                    <td>${b.ngayDenHienThi}</td>
                    <td>${b.ngayDiHienThi}</td>
                    <td>${b.tienCoc}</td>
                    <td>
                        ${b.trangThaiHienThi}
                        <c:if test="${b.quaNgayDen}">
                            <span style="color:red">Quá ngày đến (có thể no-show)</span>
                        </c:if>
                    </td>
                    <td>${b.nguon}</td>
                    <td><c:if test="${b.trangThai == 'CHO_XAC_NHAN'}">
                            <form action="${base}" method="post" style="display:inline">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="xacnhan">
                                <input type="hidden" name="id" value="${b.id}">
                                <button type="submit">Xác nhận</button>
                            </form>
                            <form action="${base}" method="post" style="display:inline"
                                  onsubmit="return confirm('Từ chối đặt phòng này?')">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="tuchoi">
                                <input type="hidden" name="id" value="${b.id}">
                                <button type="submit">Từ chối</button>
                            </form>
                        </c:if>

                        <c:if test="${b.trangThai == 'DA_XAC_NHAN'}">
                            <c:if test="${b.denNgayNhan}">
                                <form action="${base}" method="post" style="display:inline">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                    <input type="hidden" name="action" value="nhanphong">
                                    <input type="hidden" name="id" value="${b.id}">
                                    <button type="submit">Nhận phòng</button>
                                </form>
                            </c:if>
                            <form action="${base}" method="post" style="display:inline"
                                  onsubmit="return confirm('Hủy đặt phòng này?')">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="huy">
                                <input type="hidden" name="id" value="${b.id}">
                                <button type="submit">Hủy</button>
                            </form>
                        </c:if>

                        <c:if test="${b.trangThai == 'DA_NHAN_PHONG'}">
                            <a href="${dichVuUrl}?datPhongId=${b.id}">Gọi dịch vụ</a>
                            <form action="${base}" method="post" style="display:inline">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="giahan">
                                <input type="hidden" name="id" value="${b.id}">
                                <input type="date" name="ngayDiMoi" required>
                                <button type="submit">Gia hạn</button>
                            </form>
                            <form action="${base}" method="post" style="display:inline"
                                  onsubmit="return confirm('Trả phòng cho khách này?')">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="traphong">
                                <input type="hidden" name="id" value="${b.id}">
                                <button type="submit">Trả phòng</button>
                            </form>
                        </c:if>
                        <c:if test="${b.trangThai == 'DA_TRA_PHONG'}">
                            <a href="${hoaDonUrl}?datPhongId=${b.id}">Hóa đơn</a>
                        </c:if>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:if>
</body>
</html>