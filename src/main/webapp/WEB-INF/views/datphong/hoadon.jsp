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
    <title>
        <c:choose>
            <c:when test="${hoaDon != null}">Hóa đơn #${hoaDon.id} - YOU'LL NEVER WALK ALONE HOTEL</c:when>
            <c:otherwise>Hoá đơn và thanh toán - YOU'LL NEVER WALK ALONE HOTEL</c:otherwise>
        </c:choose>
    </title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .filter-group { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
        .filter-group input, .filter-group select,
        .inline-form input, .inline-form select {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .filter-group input { min-width: 260px; }
        .btn-outline {
            padding: 7px 14px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
            display: inline-block; cursor: pointer;
        }
        .btn-outline:hover { background: #efe8de; }
        .btn-action-sm {
            padding: 5px 11px; border: 1px solid #b8926a; border-radius: 5px;
            background: #b8926a; color: #fff; cursor: pointer; font-size: 12px;
            text-decoration: none; display: inline-block;
        }
        .btn-action-sm:hover { opacity: 0.9; }
        .alert-loi { color: #b91c1c; background: #fdf2f2; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #f5c2c2; }
        .alert-ok { color: #166534; background: #f0fdf4; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #bbf7d0; }
        .invoice-header {
            display: flex; justify-content: space-between; align-items: flex-start;
            flex-wrap: wrap; gap: 12px; border-bottom: 1px solid #ebe3d8; padding-bottom: 14px; margin-bottom: 14px;
        }
        .invoice-meta {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 10px 20px; font-size: 14px; color: #3b2a1e;
        }
        .badge-paid {
            display: inline-block; padding: 4px 12px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #dcfce7; color: #166534;
        }
        .badge-unpaid {
            display: inline-block; padding: 4px 12px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #fef3c7; color: #92400e;
        }
        .section-title { font-size: 16px; color: #2c1e16; margin-bottom: 12px; }
        .summary-wrap {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px; align-items: start;
        }
        .summary-table td:last-child, .num-col { text-align: right; font-variant-numeric: tabular-nums; }
        .total-row td { background: #faf7f2; font-size: 15px; color: #2c1e16; border-top: 2px solid #d8cfc4; }
        .pay-box {
            background: #fdfbf8; border: 1px solid #e2d8cc; border-radius: 8px;
            padding: 16px; margin-bottom: 14px;
        }
        .pay-box h4 { margin: 0 0 10px 0; font-size: 14px; color: #4a3525; }
        .inline-form { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
        .print-only-brand { display: none; }

        @media print {
            .sidebar, .topbar, .no-print, .pay-box { display: none !important; }
            .app, .main, .content { display: block !important; width: 100% !important; margin: 0 !important; padding: 0 !important; }
            .panel { border: none !important; box-shadow: none !important; padding: 8px 0 !important; }
            .print-only-brand { display: block; text-align: center; border-bottom: 2px solid #2c1e16; padding-bottom: 10px; margin-bottom: 16px; }
        }
    </style>
</head>
<body>
<div class="app">

    <aside class="sidebar">
        <div class="brand">
            <h1>YOU'LL NEVER WALK ALONE </h1>
            <span>HOTEL</span>
        </div>
        <% for (String[] m : menu) {
            if ("nhanvien".equals(m[0]) && !quanLy) continue;
            String linkMenu = home + "?trang=" + m[0];
            if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
            if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
            if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
            if ("hoadon".equals(m[0])) linkMenu = prefix + "/hoadon";
        %>
            <a href="<%= linkMenu %>" class="<%= "hoadon".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Hoá đơn và thanh toán</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-loi no-print"><c:out value="${loi}"/></div>
            </c:if>
            <c:if test="${param.ok == '1'}">
                <div class="alert-ok no-print">Đã cập nhật hóa đơn thành công!</div>
            </c:if>

            <c:choose>
                <%-- ==================== CHẾ ĐỘ 1: DANH SÁCH HÓA ĐƠN ==================== --%>
                <c:when test="${hoaDon == null}">
                    <div class="stats">
                        <div class="stat">
                            <div class="num">${dsHoaDon.size()}</div>
                            <div class="label">Tổng số hóa đơn</div>
                        </div>
                        <div class="stat">
                            <div class="num">${soChuaThanhToan}</div>
                            <div class="label">Chưa thanh toán</div>
                        </div>
                        <div class="stat">
                            <div class="num">${soDaThanhToan}</div>
                            <div class="label">Đã thanh toán</div>
                        </div>
                        <div class="stat">
                            <div class="num"><fmt:formatNumber value="${tongDaThu}" pattern="#,##0"/> đ</div>
                            <div class="label">Doanh thu đã thu</div>
                        </div>
                    </div>

                    <div class="panel">
                        <div class="toolbar" style="flex-wrap: wrap; gap: 12px;">
                            <form action="${base}" method="get" class="filter-group">
                                <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>"
                                       placeholder="Tìm mã HĐ, mã đặt phòng, tên khách, SĐT, phòng...">
                                <select name="trangThai">
                                    <option value="">-- Tất cả trạng thái --</option>
                                    <option value="CHUA_THANH_TOAN" ${trangThai == 'CHUA_THANH_TOAN' ? 'selected' : ''}>Chưa thanh toán</option>
                                    <option value="DA_THANH_TOAN" ${trangThai == 'DA_THANH_TOAN' ? 'selected' : ''}>Đã thanh toán</option>
                                </select>
                                <button type="submit" class="btn-sm" style="cursor: pointer;">Tìm / Lọc</button>
                                <c:if test="${not empty tuKhoa || not empty trangThai}">
                                    <a href="${base}" class="btn-outline">Xóa lọc</a>
                                </c:if>
                            </form>

                            <a href="${danhSachDatPhongUrl}" class="btn-outline">Xem danh sách đặt phòng</a>
                        </div>

                        <table>
                            <tr>
                                <th>Mã HĐ</th>
                                <th>Mã ĐP</th>
                                <th>Khách hàng</th>
                                <th>Phòng</th>
                                <th class="num-col">Tổng tiền</th>
                                <th class="num-col">Giảm giá</th>
                                <th class="num-col">Tiền cọc</th>
                                <th class="num-col">Cần thanh toán</th>
                                <th>Ngày lập</th>
                                <th>Trạng thái</th>
                                <th>Thao tác</th>
                            </tr>
                            <c:choose>
                                <c:when test="${empty dsHoaDon}">
                                    <tr><td colspan="11" class="empty">Chưa có hóa đơn nào phù hợp.</td></tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="h" items="${dsHoaDon}">
                                        <tr>
                                            <td><strong>#${h.id}</strong></td>
                                            <td>#${h.datPhongId}</td>
                                            <td>
                                                <strong><c:out value="${h.tenKhach}"/></strong>
                                                <c:if test="${not empty h.sdtKhach}">
                                                    <br><small style="color:#7c6a5a;"><c:out value="${h.sdtKhach}"/></small>
                                                </c:if>
                                            </td>
                                            <td><strong><c:out value="${h.soPhong}"/></strong></td>
                                            <td class="num-col"><fmt:formatNumber value="${h.tongHienThi}" pattern="#,##0"/> đ</td>
                                            <td class="num-col"><fmt:formatNumber value="${h.giamGia}" pattern="#,##0"/> đ</td>
                                            <td class="num-col"><fmt:formatNumber value="${h.tienCoc}" pattern="#,##0"/> đ</td>
                                            <td class="num-col">
                                                <strong>
                                                    <c:choose>
                                                        <c:when test="${h.khachCanTra >= 0}">
                                                            <fmt:formatNumber value="${h.khachCanTra}" pattern="#,##0"/> đ
                                                        </c:when>
                                                        <c:otherwise>
                                                            Hoàn <fmt:formatNumber value="${-h.khachCanTra}" pattern="#,##0"/> đ
                                                        </c:otherwise>
                                                    </c:choose>
                                                </strong>
                                            </td>
                                            <td>${h.ngayTaoHienThi}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${h.daThanhToan}">
                                                        <span class="badge-paid">Đã thanh toán</span>
                                                        <br><small style="color:#166534;">${h.phuongThucHienThi}</small>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge-unpaid">Chưa thanh toán</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <a href="${base}?datPhongId=${h.datPhongId}" class="${h.daThanhToan ? 'btn-outline' : 'btn-action-sm'}">
                                                    ${h.daThanhToan ? 'Xem / In' : 'Thanh toán'}
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </table>
                    </div>
                </c:when>

                <%-- ==================== CHẾ ĐỘ 2: CHI TIẾT & THANH TOÁN HÓA ĐƠN ==================== --%>
                <c:otherwise>
                    <div class="print-only-brand">
                        <h2 style="margin:0;">YOU'LL NEVER WALK ALONE HOTEL</h2>
                        <p style="margin:4px 0 0 0; font-size:13px;">PHIẾU THANH TOÁN DỊCH VỤ LƯU TRÚ</p>
                    </div>

                    <!-- THÔNG TIN CHUNG HÓA ĐƠN -->
                    <div class="panel">
                        <div class="invoice-header">
                            <div>
                                <h3 style="margin: 0 0 6px 0; font-size: 19px; color: #2c1e16;">Hóa đơn #${hoaDon.id}</h3>
                                <c:choose>
                                    <c:when test="${hoaDon.daThanhToan}">
                                        <span class="badge-paid">Đã thanh toán (${hoaDon.phuongThucHienThi})</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge-unpaid">Chưa thanh toán</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="no-print" style="display:flex; gap:8px; flex-wrap:wrap;">
                                <button type="button" class="btn-outline" onclick="window.print()">In hóa đơn</button>
                                <a href="${base}" class="btn-outline">&laquo; Danh sách hóa đơn</a>
                                <a href="${danhSachDatPhongUrl}" class="btn-outline">Danh sách đặt phòng</a>
                            </div>
                        </div>

                        <div class="invoice-meta">
                            <div>Khách hàng: <strong><c:out value="${booking.tenKhach}"/></strong></div>
                            <div>Phòng đặt: <strong><c:out value="${booking.soPhong}"/></strong> (Đơn #${booking.id})</div>
                            <div>Thời gian ở: <strong>${booking.ngayDenHienThi}</strong> &rarr; <strong>${booking.ngayDiHienThi}</strong></div>
                            <div>Ngày lập hóa đơn: <strong>${hoaDon.ngayTaoHienThi}</strong></div>
                        </div>
                    </div>

                    <!-- TIỀN PHÒNG -->
                    <div class="panel">
                        <h3 class="section-title">Tiền phòng</h3>
                        <table>
                            <tr>
                                <th>Phòng</th>
                                <th>Từ</th>
                                <th>Đến</th>
                                <th>Số đêm</th>
                                <th class="num-col">Đơn giá</th>
                                <th class="num-col">Thành tiền</th>
                            </tr>
                            <c:forEach var="r" items="${doanO}">
                                <tr>
                                    <td><strong>${r.soPhong}</strong></td>
                                    <td>${r.tuNgayHienThi}</td>
                                    <td>${r.denNgayHienThi}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${r.theoGio}">${r.soBlock} block (30 phút)</c:when>
                                            <c:otherwise>${r.soDem}</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="num-col"><fmt:formatNumber value="${r.donGia}" pattern="#,##0"/> đ<c:if test="${r.theoGio}">/giờ</c:if></td>
                                    <td class="num-col"><fmt:formatNumber value="${r.thanhTien}" pattern="#,##0"/> đ</td>
                                </tr>
                            </c:forEach>
                            <tr class="total-row">
                                <td colspan="5"><strong>Cộng tiền phòng</strong></td>
                                <td class="num-col"><strong><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</strong></td>
                            </tr>
                        </table>
                    </div>

                    <!-- DỊCH VỤ -->
                    <div class="panel">
                        <h3 class="section-title">Dịch vụ sử dụng</h3>
                        <c:choose>
                            <c:when test="${empty dsDichVu}">
                                <p style="color: #7c6a5a; font-size: 14px; margin: 0;">Không sử dụng dịch vụ.</p>
                            </c:when>
                            <c:otherwise>
                                <table>
                                    <tr>
                                        <th>Dịch vụ</th>
                                        <th>Số lượng</th>
                                        <th class="num-col">Đơn giá</th>
                                        <th class="num-col">Thành tiền</th>
                                        <th>Ngày</th>
                                    </tr>
                                    <c:forEach var="u" items="${dsDichVu}">
                                        <tr>
                                            <td><c:out value="${u.tenDichVu}"/></td>
                                            <td>${u.soLuong}</td>
                                            <td class="num-col"><fmt:formatNumber value="${u.donGia}" pattern="#,##0"/> đ</td>
                                            <td class="num-col"><fmt:formatNumber value="${u.thanhTien}" pattern="#,##0"/> đ</td>
                                            <td>${u.ngaySuDung}</td>
                                        </tr>
                                    </c:forEach>
                                    <tr class="total-row">
                                        <td colspan="3"><strong>Cộng dịch vụ</strong></td>
                                        <td class="num-col"><strong><fmt:formatNumber value="${tienDichVu}" pattern="#,##0"/> đ</strong></td>
                                        <td></td>
                                    </tr>
                                </table>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <!-- TỔNG KẾT & THANH TOÁN -->
                    <div class="panel">
                        <h3 class="section-title">Tổng kết thanh toán</h3>
                        <div class="summary-wrap">
                            <table class="summary-table">
                                <tr>
                                    <td>Tiền phòng</td>
                                    <td><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</td>
                                </tr>
                                <tr>
                                    <td>Dịch vụ</td>
                                    <td><fmt:formatNumber value="${tienDichVu}" pattern="#,##0"/> đ</td>
                                </tr>
                                <tr>
                                    <td><strong>Tổng tiền</strong></td>
                                    <td><strong><fmt:formatNumber value="${tong}" pattern="#,##0"/> đ</strong></td>
                                </tr>
                                <tr>
                                    <td>Giảm giá</td>
                                    <td>- <fmt:formatNumber value="${hoaDon.giamGia}" pattern="#,##0"/> đ</td>
                                </tr>
                                <tr>
                                    <td>Đã đặt cọc</td>
                                    <td>- <fmt:formatNumber value="${booking.tienCoc}" pattern="#,##0"/> đ</td>
                                </tr>
                                <tr class="total-row">
                                    <td><strong>${conLai >= 0 ? 'Khách cần thanh toán' : 'Hoàn lại cho khách'}</strong></td>
                                    <td><strong><fmt:formatNumber value="${conLai >= 0 ? conLai : -conLai}" pattern="#,##0"/> đ</strong></td>
                                </tr>
                            </table>

                            <c:if test="${not hoaDon.daThanhToan}">
                                <div class="no-print">
                                    <div class="pay-box">
                                        <h4>Cập nhật giảm giá</h4>
                                        <form action="${base}" method="post" class="inline-form">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="giamgia">
                                            <input type="hidden" name="datPhongId" value="${booking.id}">
                                            <input type="text" name="giamGia" placeholder="Số tiền giảm..."
                                                   value="<c:out value='${empty giamGiaNhap ? hoaDon.giamGia : giamGiaNhap}'/>">
                                            <button type="submit" class="btn-outline">Cập nhật</button>
                                        </form>
                                    </div>

                                    <div class="pay-box">
                                        <h4>Xác nhận thanh toán</h4>
                                        <form action="${base}" method="post" class="inline-form"
                                              onsubmit="return confirm('Xác nhận đã thu tiền cho hóa đơn #${hoaDon.id}?')">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="thanhtoan">
                                            <input type="hidden" name="datPhongId" value="${booking.id}">
                                            <select name="phuongThuc">
                                                <option value="">-- Chọn phương thức --</option>
                                                <option value="TIEN_MAT">Tiền mặt</option>
                                                <option value="CHUYEN_KHOAN">Chuyển khoản</option>
                                            </select>
                                            <button type="submit" class="btn-sm" style="cursor: pointer;">Xác nhận đã thanh toán</button>
                                        </form>
                                    </div>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>

        </div>
    </div>

</div>
</body>
</html>