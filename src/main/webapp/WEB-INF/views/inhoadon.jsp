<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>In hóa đơn</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { border-collapse: collapse; width: 100%; margin-bottom: 14px; }
        th, td { border: 1px solid #444; padding: 6px; text-align: left; }
        .so { text-align: right; }
        .tieude { text-align: center; }
        /* Khi in: ẩn nút và liên kết, giữ nội dung hóa đơn */
        @media print {
            .no-print { display: none !important; }
            body { margin: 0; }
        }
    </style>
</head>
<body>
    <%-- Phần chỉ hiện trên màn hình: lỗi, nút In, liên kết quay lại --%>
    <div class="no-print">
        <p style="color:red"><c:out value="${loi}"/></p>
        <a href="${dsHoaDonUrl}">&larr; Danh sách hóa đơn</a>
        <c:if test="${not empty hoaDon}">
            | <a href="${hoaDonUrl}?datPhongId=${booking.id}">Trang chi tiết hóa đơn</a>
            <button type="button" onclick="window.print()">In hóa đơn</button>
        </c:if>
    </div>

    <c:if test="${not empty hoaDon}">
        <div class="tieude">
            <h2>YOU'LL NEVER WALK ALONE HOTEL</h2>
            <h3>HÓA ĐƠN #${hoaDon.id}</h3>
        </div>

        <p>Khách hàng: <b><c:out value="${booking.tenKhach}"/></b></p>
        <p>Phòng đặt: <b><c:out value="${booking.soPhong}"/></b> (Đơn #${booking.id})</p>
        <p>Thời gian ở: ${booking.ngayDenHienThi} &rarr; ${booking.ngayDiHienThi}</p>
        <p>Ngày lập hóa đơn: ${hoaDon.ngayTaoHienThi}</p>
        <p>Đã thanh toán (${hoaDon.phuongThucHienThi})</p>

        <h4>Tiền phòng</h4>
        <table>
            <tr><th>Phòng</th><th>Từ</th><th>Đến</th><th>Số đêm / block</th><th class="so">Đơn giá</th><th class="so">Thành tiền</th></tr>
            <c:forEach var="r" items="${doanO}">
                <tr>
                    <td><c:out value="${r.soPhong}"/></td>
                    <td>${r.tuNgayHienThi}</td>
                    <td>${r.denNgayHienThi}</td>
                    <td>
                        <c:choose>
                            <c:when test="${r.theoGio}">${r.soBlock} block (30 phút)</c:when>
                            <c:otherwise>${r.soDem}</c:otherwise>
                        </c:choose>
                    </td>
                    <td class="so"><fmt:formatNumber value="${r.donGia}" pattern="#,##0"/> đ<c:if test="${r.theoGio}">/giờ</c:if></td>
                    <td class="so"><fmt:formatNumber value="${r.thanhTien}" pattern="#,##0"/> đ</td>
                </tr>
            </c:forEach>
            <tr><td colspan="5"><b>Cộng tiền phòng</b></td><td class="so"><b><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</b></td></tr>
        </table>

        <h4>Dịch vụ</h4>
        <c:choose>
            <c:when test="${empty dsDichVu}">
                <p>Không sử dụng dịch vụ.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <tr><th>Dịch vụ</th><th>Số lượng</th><th class="so">Đơn giá</th><th class="so">Thành tiền</th><th>Ngày dùng</th></tr>
                    <c:forEach var="u" items="${dsDichVu}">
                        <tr>
                            <td><c:out value="${u.tenDichVu}"/></td>
                            <td>${u.soLuong}</td>
                            <td class="so"><fmt:formatNumber value="${u.donGia}" pattern="#,##0"/> đ</td>
                            <td class="so"><fmt:formatNumber value="${u.thanhTien}" pattern="#,##0"/> đ</td>
                            <td>${u.ngaySuDung}</td>
                        </tr>
                    </c:forEach>
                    <tr><td colspan="3"><b>Cộng dịch vụ</b></td><td class="so"><b><fmt:formatNumber value="${tienDichVu}" pattern="#,##0"/> đ</b></td><td></td></tr>
                </table>
            </c:otherwise>
        </c:choose>

        <c:if test="${not empty dsDenBu}">
            <h4>Phí đền bù thiết bị</h4>
            <table>
                <tr><th>Thiết bị</th><th>SL</th><th>Mức độ</th><th>Bên chịu</th><th class="so">Đơn giá</th><th class="so">Khách trả</th><th>Ghi chú</th></tr>
                <c:forEach var="cp" items="${dsDenBu}">
                    <tr>
                        <td><c:out value="${cp.tenThietBi}"/></td>
                        <td>${cp.soLuong}</td>
                        <td>${cp.tinhTrangLabel}</td>
                        <td>${cp.nguoiChiuLabel}</td>
                        <td class="so"><fmt:formatNumber value="${cp.donGia}" pattern="#,##0"/> đ</td>
                        <td class="so"><fmt:formatNumber value="${cp.thanhTien}" pattern="#,##0"/> đ</td>
                        <td><c:out value="${empty cp.ghiChu ? '-' : cp.ghiChu}"/></td>
                    </tr>
                </c:forEach>
                <tr><td colspan="5"><b>Cộng phí đền bù (Khách chịu)</b></td><td class="so"><b><fmt:formatNumber value="${phiDenBu}" pattern="#,##0"/> đ</b></td><td></td></tr>
            </table>
        </c:if>

        <h4>Tổng kết</h4>
        <table>
            <tr><td>Tiền phòng</td><td class="so"><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</td></tr>
            <tr><td>Tiền dịch vụ</td><td class="so"><fmt:formatNumber value="${tienDichVu}" pattern="#,##0"/> đ</td></tr>
            <c:if test="${phiDenBu > 0}">
                <tr><td>Phí đền bù thiết bị</td><td class="so"><fmt:formatNumber value="${phiDenBu}" pattern="#,##0"/> đ</td></tr>
            </c:if>
            <tr><td><b>Tổng cộng</b></td><td class="so"><b><fmt:formatNumber value="${tong}" pattern="#,##0"/> đ</b></td></tr>
            <tr><td>Giảm giá</td><td class="so">- <fmt:formatNumber value="${hoaDon.giamGia}" pattern="#,##0"/> đ</td></tr>
            <tr><td>Tiền cọc đã nhận</td><td class="so">- <fmt:formatNumber value="${booking.tienCoc}" pattern="#,##0"/> đ</td></tr>
            <tr>
                <td><b>${conLai >= 0 ? 'Khách cần thanh toán' : 'Hoàn lại cho khách'}</b></td>
                <td class="so"><b><fmt:formatNumber value="${conLai >= 0 ? conLai : -conLai}" pattern="#,##0"/> đ</b></td>
            </tr>
        </table>
        <p class="tieude">Cảm ơn quý khách!</p>
    </c:if>
</body>
</html>
