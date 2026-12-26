<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String home = prefix + "/home";

    String flashOk = (String) session.getAttribute("flashOk");
    String flashLoi = (String) session.getAttribute("flashLoi");
    Integer flashHoaDonDpId = (Integer) session.getAttribute("flashHoaDonDpId");
    session.removeAttribute("flashOk");
    session.removeAttribute("flashLoi");
    session.removeAttribute("flashHoaDonDpId");

    String[][] menu = {
        {"tongquan", quanLy ? "Dashboard" : "Trang chủ", quanLy ? "Bảng điều khiển quản lý" : "Quầy lễ tân"},
        {"phong", "Phòng", "Quản lý phòng"},
        {"datphong", "Đặt phòng", "Quản lý đặt phòng"},
        {"checkin", "Check-in / Check-out", "Check-in / Check-out"},
        {"khachhang", "Khách hàng", "Quản lý khách hàng"},
        {"dichvu", "Dịch vụ", "Quản lý dịch vụ"},
        {"hoadon", "Hoá đơn", "Hoá đơn và thanh toán"},
        {"nhanvien", "Nhân viên", "Quản lý nhân viên"}
    };
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Check-in / Check-out - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .search-bar { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
        .search-bar input {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16; min-width: 300px;
        }
        .btn-outline {
            padding: 6px 12px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 12px; background: #faf7f2;
            display: inline-block; cursor: pointer;
        }
        .btn-outline:hover { background: #efe8de; }
        .btn-checkin {
            padding: 6px 12px; border: 1px solid #15803d; border-radius: 6px;
            background: #16a34a; color: #fff; cursor: pointer; font-size: 12px; font-weight: 600;
        }
        .btn-checkin:hover { background: #15803d; }
        .btn-checkout {
            padding: 6px 12px; border: 1px solid #b8926a; border-radius: 6px;
            background: #b8926a; color: #fff; cursor: pointer; font-size: 12px; font-weight: 600;
        }
        .btn-checkout:hover { opacity: 0.9; }
        .btn-danger-sm {
            padding: 6px 10px; border: 1px solid #d98282; border-radius: 6px;
            background: #fdf2f2; color: #b91c1c; cursor: pointer; font-size: 12px;
        }
        .badge-ok {
            display: inline-block; padding: 3px 9px; border-radius: 12px;
            font-size: 11px; font-weight: 600; background: #dcfce7; color: #166534;
        }
        .badge-due {
            display: inline-block; padding: 3px 9px; border-radius: 12px;
            font-size: 11px; font-weight: 600; background: #fef3c7; color: #92400e;
        }
        .badge-late {
            display: inline-block; padding: 3px 9px; border-radius: 12px;
            font-size: 11px; font-weight: 600; background: #fee2e2; color: #b91c1c;
        }
        .alert-loi {
            color: #b91c1c; background: #fdf2f2; padding: 11px 14px;
            border-radius: 6px; margin-bottom: 14px; border: 1px solid #f5c2c2;
        }
        .alert-ok {
            color: #166534; background: #f0fdf4; padding: 11px 14px;
            border-radius: 6px; margin-bottom: 14px; border: 1px solid #bbf7d0;
            display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px;
        }
        .num-col { text-align: right; font-variant-numeric: tabular-nums; }
    </style>
</head>
<body>
<div class="app">

<jsp:include page="/WEB-INF/views/common/sidebar.jsp" />


    <div class="main">
        <div class="topbar">
            <h2>Check-in / Check-out</h2>
            <div class="user">
                <span><c:out value="${sessionScope.user.tenDangNhap}"/> (<c:choose><c:when test="${sessionScope.user.vaiTro == 'QUAN_LY'}">Quản lý</c:when><c:when test="${sessionScope.user.vaiTro == 'LE_TAN'}">Lễ tân</c:when><c:when test="${sessionScope.user.vaiTro == 'KHACH_HANG'}">Khách hàng</c:when><c:otherwise>Không xác định</c:otherwise></c:choose>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <% if (flashLoi != null) { %>
                <div class="alert-loi"><%= flashLoi %></div>
            <% } %>
            <% if (flashOk != null) { %>
                <div class="alert-ok">
                    <span><%= flashOk %></span>
                    <% if (flashHoaDonDpId != null) { %>
                        <a href="<%= prefix %>/hoadon?datPhongId=<%= flashHoaDonDpId %>" class="btn-checkout">Thanh toán hoá đơn ngay &rarr;</a>
                    <% } %>
                </div>
            <% } %>

            <!-- THỐNG KÊ NHANH TRONG NGÀY -->
            <div class="stats">
                <div class="stat">
                    <div class="num">${soChoCheckIn}</div>
                    <div class="label">Chờ check-in hôm nay</div>
                </div>
                <div class="stat">
                    <div class="num">${soDangO}</div>
                    <div class="label">Phòng đang lưu trú</div>
                </div>
                <div class="stat">
                    <div class="num">${soTraHomNay}</div>
                    <div class="label">Đến hạn trả phòng hôm nay</div>
                </div>
                <div class="stat">
                    <div class="num">${soDaTraHomNay}</div>
                    <div class="label">Đã check-out hôm nay</div>
                </div>
            </div>

            <!-- TÌM KIẾM NHANH TẠI QUẦY -->
            <div class="panel">
                <div class="toolbar" style="flex-wrap: wrap; gap: 12px; margin-bottom: 0;">
                    <form action="${base}" method="get" class="search-bar">
                        <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>"
                               placeholder="Tìm mã đặt phòng, tên khách, SĐT, CCCD, số phòng...">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Tìm khách</button>
                        <c:if test="${not empty tuKhoa}">
                            <a href="${base}" class="btn-outline">Xóa tìm kiếm</a>
                        </c:if>
                    </form>

                    <div style="display: flex; gap: 8px; flex-wrap: wrap;">
                        <a href="${prefix}/datphong" class="btn-outline">+ Tạo đặt phòng mới</a>
                        <a href="${prefix}/hoadon" class="btn-outline">Danh sách hoá đơn</a>
                    </div>
                </div>
            </div>

            <!-- 1. DANH SÁCH CHỜ CHECK-IN -->
            <div class="panel">
                <h3>1. Khách chờ Check-in hôm nay</h3>
                <table>
                    <tr>
                        <th>Mã ĐP</th>
                        <th>Khách hàng</th>
                        <th>CCCD</th>
                        <th>Phòng</th>
                        <th>Nhận dự kiến</th>
                        <th>Trả dự kiến</th>
                        <th class="num-col">Tiền cọc</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                    <c:choose>
                        <c:when test="${empty dsCheckIn}">
                            <tr><td colspan="9" class="empty">Không có khách chờ check-in hôm nay.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="b" items="${dsCheckIn}">
                                <tr>
                                    <td><strong>#${b.id}</strong></td>
                                    <td>
                                        <strong><c:out value="${b.hoTen}"/></strong>
                                        <c:if test="${not empty b.sdt}">
                                            <br><small style="color:#7c6a5a;"><c:out value="${b.sdt}"/></small>
                                        </c:if>
                                    </td>
                                    <td><c:out value="${empty b.cccd ? '-' : b.cccd}"/></td>
                                    <td>
                                        <strong>${b.soPhong}</strong>
                                        <c:if test="${not b.phongSanSang}">
                                            <br><span class="badge-late">Phòng chưa trống</span>
                                        </c:if>
                                    </td>
                                    <td>${b.ngayDenHienThi}</td>
                                    <td>${b.ngayDiHienThi}</td>
                                    <td class="num-col"><fmt:formatNumber value="${b.tienCoc}" pattern="#,##0"/> đ</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${b.quaHan}">
                                                <span class="badge-late">Trễ ngày nhận</span>
                                            </c:when>
                                            <c:when test="${b.chuaDenNgay}">
                                                <span class="badge-due">Chưa đến ngày</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge-ok">Đúng lịch hôm nay</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td style="white-space: nowrap;">
                                        <c:if test="${b.denNgayNhan}">
                                            <form action="${base}" method="post" style="display:inline;"
                                                  data-ho-ten="<c:out value='${b.hoTen}'/>"
                                                  data-so-phong="<c:out value='${b.soPhong}'/>"
                                                  onsubmit="return confirm('Xác nhận Check-in cho khách ' + this.dataset.hoTen + ' vào phòng ' + this.dataset.soPhong + '?')">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="checkin">
                                                <input type="hidden" name="id" value="${b.id}">
                                                <button type="submit" class="btn-checkin">Check-in</button>
                                            </form>
                                        </c:if>
                                        <form action="${base}" method="post" style="display:inline; margin-left: 4px;"
                                              onsubmit="return confirm('Hủy đơn đặt phòng #${b.id}?')">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="huy">
                                            <input type="hidden" name="id" value="${b.id}">
                                            <button type="submit" class="btn-danger-sm">Huỷ</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </table>
            </div>

            <!-- 2. KHÁCH ĐANG LƯU TRÚ & CHECK-OUT -->
            <div class="panel">
                <h3>2. Khách đang lưu trú &amp; Check-out</h3>
                <table>
                    <tr>
                        <th>Mã ĐP</th>
                        <th>Khách hàng</th>
                        <th>Phòng</th>
                        <th>Đã nhận phòng</th>
                        <th>Trả dự kiến</th>
                        <th class="num-col">Dịch vụ đã gọi</th>
                        <th>Tình trạng</th>
                        <th>Thao tác</th>
                    </tr>
                    <c:choose>
                        <c:when test="${empty dsDangO}">
                            <tr><td colspan="8" class="empty">Hiện không có khách nào đang lưu trú.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="b" items="${dsDangO}">
                                <tr>
                                    <td><strong>#${b.id}</strong></td>
                                    <td>
                                        <strong><c:out value="${b.hoTen}"/></strong>
                                        <c:if test="${not empty b.sdt}">
                                            <br><small style="color:#7c6a5a;"><c:out value="${b.sdt}"/></small>
                                        </c:if>
                                    </td>
                                    <td><strong>${b.soPhong}</strong></td>
                                    <td>${b.ngayDenHienThi}</td>
                                    <td>${b.ngayDiHienThi}</td>
                                    <td class="num-col"><fmt:formatNumber value="${b.tienDichVu}" pattern="#,##0"/> đ</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${b.quaHanTra}">
                                                <span class="badge-late">Quá hạn trả phòng</span>
                                            </c:when>
                                            <c:when test="${b.denHanTra}">
                                                <span class="badge-due">Trả phòng hôm nay</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge-ok">Đang lưu trú</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td style="white-space: nowrap;">
                                        <a href="${ctx}/letan/goidichvu?datPhongId=${b.id}" class="btn-outline">+ Dịch vụ</a>
                                        <form action="${base}" method="post" style="display:inline; margin-left: 4px;"
                                              data-so-phong="<c:out value='${b.soPhong}'/>"
                                              onsubmit="return confirm('Xác nhận Check-out phòng ' + this.dataset.soPhong + ' và lập hoá đơn thanh toán?')">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="checkout">
                                            <input type="hidden" name="id" value="${b.id}">
                                            <button type="submit" class="btn-checkout">Check-out</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </table>
            </div>

        </div>
    </div>

</div>
</body>
</html>