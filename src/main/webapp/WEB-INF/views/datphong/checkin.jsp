<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String vaiTroLabel = quanLy ? "Quản lý" : (currentUser != null && "LE_TAN".equals(currentUser.getVaiTro()) ? "Lễ tân" : (currentUser != null && "KHACH_HANG".equals(currentUser.getVaiTro()) ? "Khách hàng" : "Không xác định"));
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : (quanLy ? "Q" : "L");

    String flashOk = (String) session.getAttribute("flashOk");
    String flashLoi = (String) session.getAttribute("flashLoi");
    Integer flashHoaDonDpId = (Integer) session.getAttribute("flashHoaDonDpId");
    session.removeAttribute("flashOk");
    session.removeAttribute("flashLoi");
    session.removeAttribute("flashHoaDonDpId");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Check-in / Check-out - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        /* Thống kê nhanh */
        .kpi-strip {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 14px;
            margin-bottom: 20px;
        }
        .kpi-card {
            background: #FFFFFF;
            border: 1px solid var(--border-hairline);
            border-top: 3px solid var(--sand-400);
            border-radius: 14px;
            padding: 15px 18px;
            box-shadow: var(--shadow-sm);
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        .kpi-card.is-wait { border-top-color: #D97706; }
        .kpi-card.is-stay { border-top-color: #16A34A; }
        .kpi-card.is-due { border-top-color: #2563EB; }
        .kpi-label {
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-muted);
        }
        .kpi-num {
            font-family: var(--font-2);
            font-size: 25px;
            font-weight: 800;
            color: var(--espresso-900);
            line-height: 1.15;
            font-variant-numeric: tabular-nums;
        }

        /* Thanh tìm kiếm & nút điều hướng */
        .toolbar-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
            justify-content: space-between;
        }
        .search-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
            flex: 1;
            min-width: 260px;
        }
        .search-bar input {
            flex: 1;
            min-width: 220px;
            max-width: 380px;
            height: 40px;
            padding: 0 14px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            background: #FCFAF7;
            color: var(--espresso-900);
            font-family: var(--font-1);
            font-size: 13.5px;
            outline: none;
            box-sizing: border-box;
            transition: var(--transition);
        }
        .search-bar input:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }
        .btn-group {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }

        /* Header panel */
        .panel-head-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            border-bottom: 1px solid var(--border-hairline);
            padding-bottom: 14px;
            margin-bottom: 16px;
        }
        .head-title-wrap {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .head-icon {
            width: 34px;
            height: 34px;
            border-radius: 9px;
            background: var(--sand-100);
            color: var(--espresso-800);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .panel-head-row h3 {
            margin: 0;
            font-family: var(--font-2);
            font-size: 16.5px;
            font-weight: 700;
            color: var(--espresso-900);
        }
        .count-chip {
            display: inline-flex;
            padding: 3px 10px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--espresso-800);
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Nút */
        .btn-primary-ynwa {
            height: 40px;
            padding: 0 20px;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13.5px;
            font-weight: 700;
            text-transform: none;
            letter-spacing: 0.01em;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.22);
            transition: var(--transition);
        }
        .btn-primary-ynwa:hover {
            background: var(--espresso-800);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }
        .btn-outline-ynwa {
            height: 36px;
            padding: 0 14px;
            border-radius: 9px;
            border: 1.5px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-outline-ynwa:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }
        .btn-dark-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: none;
            background: var(--espresso-800);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            text-decoration: none;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-dark-ynwa:hover {
            background: var(--espresso-900);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(26, 19, 14, 0.2);
        }
        .btn-checkin-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: 1px solid #15803D;
            background: #16A34A;
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 700;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-checkin-ynwa:hover {
            background: #15803D;
            transform: none;
            box-shadow: none;
        }
        .btn-checkout-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 700;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-checkout-ynwa:hover {
            background: var(--espresso-800);
            transform: none;
            box-shadow: none;
        }
        .btn-danger-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: 1.5px solid #F2B8B5;
            background: #FFF6F6;
            color: #B42318;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-danger-ynwa:hover {
            background: #FEE4E2;
            border-color: #E28681;
            color: #912018;
            transform: none;
            box-shadow: none;
        }

        /* Bảng */
        .table-wrap {
            overflow-x: auto;
        }
        .ynwa-table {
            width: 100%;
            border-collapse: collapse;
        }
        .ynwa-table th {
            background: var(--sand-50);
            color: var(--text-muted);
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            padding: 12px 14px;
            text-align: left;
            border-bottom: 1px solid var(--border-hairline);
            white-space: nowrap;
        }
        .ynwa-table td {
            padding: 14px;
            font-size: 13.5px;
            color: var(--espresso-900);
            border-bottom: 1px solid var(--border-hairline);
            vertical-align: middle;
        }
        .ynwa-table tbody tr:last-child td { border-bottom: none; }
        .ynwa-table tbody tr:hover { background: #FCFAF7; }

        .num-col {
            text-align: right !important;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .order-id {
            font-family: var(--font-2);
            font-weight: 800;
            color: var(--espresso-900);
        }
        .sub-text {
            display: block;
            font-size: 12px;
            color: var(--text-muted);
            margin-top: 2px;
        }
        .room-badge {
            display: inline-flex;
            align-items: center;
            padding: 4px 10px;
            border-radius: 8px;
            background: var(--sand-100);
            color: var(--espresso-900);
            font-family: var(--font-2);
            font-size: 13px;
            font-weight: 800;
            white-space: nowrap;
        }
        .status-pill {
            display: inline-flex;
            align-items: center;
            padding: 4px 11px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }
        .st-ok { background: #DCFCE7; color: #166534; }
        .st-due { background: #FEF3C7; color: #92400E; }
        .st-late { background: #FEE2E2; color: #B91C1C; }
        .st-inline { margin-top: 4px; font-size: 11px; padding: 2px 8px; }

        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
        }

        /* Thông báo */
        .alert-loi {
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            font-size: 13.5px;
            font-weight: 500;
        }
        .alert-ok {
            background: #F0FDF4;
            color: #166534;
            border: 1px solid #BBF7D0;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            font-size: 13.5px;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Check-in / Check-out</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <%= vaiTroLabel %></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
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
                        <a href="<%= prefix %>/hoadon?datPhongId=<%= flashHoaDonDpId %>" class="btn-primary-ynwa" style="height:34px; padding:0 14px; font-size:12.5px;">Thanh toán hoá đơn ngay &rarr;</a>
                    <% } %>
                </div>
            <% } %>

            <!-- THỐNG KÊ NHANH TRONG NGÀY -->
            <div class="kpi-strip">
                <div class="kpi-card is-wait">
                    <span class="kpi-label">Chờ check-in hôm nay</span>
                    <span class="kpi-num">${soChoCheckIn}</span>
                </div>
                <div class="kpi-card is-stay">
                    <span class="kpi-label">Phòng đang lưu trú</span>
                    <span class="kpi-num">${soDangO}</span>
                </div>
                <div class="kpi-card is-due">
                    <span class="kpi-label">Đến hạn trả phòng hôm nay</span>
                    <span class="kpi-num">${soTraHomNay}</span>
                </div>
                <div class="kpi-card">
                    <span class="kpi-label">Đã check-out hôm nay</span>
                    <span class="kpi-num">${soDaTraHomNay}</span>
                </div>
            </div>

            <!-- TÌM KIẾM NHANH TẠI QUẦY -->
            <div class="panel">
                <div class="toolbar-bar">
                    <form action="${base}" method="get" class="search-bar">
                        <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>"
                               placeholder="Tìm mã đặt phòng, tên khách, SĐT, CCCD, số phòng...">
                        <button type="submit" class="btn-primary-ynwa">Tìm khách</button>
                        <c:if test="${not empty tuKhoa}">
                            <a href="${base}" class="btn-outline-ynwa">Xóa tìm kiếm</a>
                        </c:if>
                    </form>

                    <div class="btn-group">
                        <a href="<%= prefix %>/datphong" class="btn-outline-ynwa">+ Tạo đặt phòng mới</a>
                        <a href="<%= prefix %>/hoadon" class="btn-outline-ynwa">Danh sách hoá đơn</a>
                    </div>
                </div>
            </div>

            <!-- 1. DANH SÁCH CHỜ CHECK-IN -->
            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
                                <polyline points="10 17 15 12 10 7"/>
                                <line x1="15" y1="12" x2="3" y2="12"/>
                            </svg>
                        </div>
                        <h3>1. Khách chờ Check-in hôm nay</h3>
                    </div>
                    <c:if test="${not empty dsCheckIn}">
                        <span class="count-chip">${dsCheckIn.size()} đơn</span>
                    </c:if>
                </div>

                <div class="table-wrap">
                    <table class="ynwa-table">
                        <thead>
                            <tr>
                                <th>Mã ĐP</th>
                                <th>Khách hàng</th>
                                <th>CCCD</th>
                                <th>Phòng</th>
                                <th>Nhận dự kiến</th>
                                <th>Trả dự kiến</th>
                                <th class="num-col">Tiền cọc</th>
                                <th>Trạng thái</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsCheckIn}">
                                    <tr>
                                        <td colspan="9" class="empty" style="text-align: center; padding: 34px; color: var(--text-muted);">
                                            Không có khách chờ check-in hôm nay.
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="b" items="${dsCheckIn}">
                                        <tr>
                                            <td><span class="order-id">#${b.id}</span></td>
                                            <td>
                                                <strong><c:out value="${b.hoTen}"/></strong>
                                                <c:if test="${not empty b.sdt}">
                                                    <span class="sub-text"><c:out value="${b.sdt}"/></span>
                                                </c:if>
                                            </td>
                                            <td style="color: var(--text-muted); white-space: nowrap;"><c:out value="${empty b.cccd ? '-' : b.cccd}"/></td>
                                            <td>
                                                <span class="room-badge">${b.soPhong}</span>
                                                <c:if test="${not b.phongSanSang}">
                                                    <br><span class="status-pill st-late st-inline">Phòng chưa trống</span>
                                                </c:if>
                                            </td>
                                            <td style="white-space: nowrap;">${b.ngayDenHienThi}</td>
                                            <td style="white-space: nowrap;">${b.ngayDiHienThi}</td>
                                            <td class="num-col"><strong><fmt:formatNumber value="${b.tienCoc}" pattern="#,##0"/> đ</strong></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${b.quaHan}">
                                                        <span class="status-pill st-late">Trễ ngày nhận</span>
                                                    </c:when>
                                                    <c:when test="${b.chuaDenNgay}">
                                                        <span class="status-pill st-due">Chưa đến ngày</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-pill st-ok">Đúng lịch hôm nay</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <c:if test="${b.denNgayNhan}">
                                                        <form action="${base}" method="post" style="display:inline;"
                                                              data-ho-ten="<c:out value='${b.hoTen}'/>"
                                                              data-so-phong="<c:out value='${b.soPhong}'/>"
                                                              onsubmit="return confirm('Xác nhận Check-in cho khách ' + this.dataset.hoTen + ' vào phòng ' + this.dataset.soPhong + '?')">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="checkin">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="submit" class="btn-checkin-ynwa">Check-in</button>
                                                        </form>
                                                    </c:if>
                                                    <form action="${base}" method="post" style="display:inline;"
                                                          onsubmit="return confirm('Hủy đơn đặt phòng #${b.id}?')">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="huy">
                                                        <input type="hidden" name="id" value="${b.id}">
                                                        <button type="submit" class="btn-danger-ynwa">Huỷ</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- 2. KHÁCH ĐANG LƯU TRÚ & CHECK-OUT -->
            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                                <polyline points="16 17 21 12 16 7"/>
                                <line x1="21" y1="12" x2="9" y2="12"/>
                            </svg>
                        </div>
                        <h3>2. Khách đang lưu trú &amp; Check-out</h3>
                    </div>
                    <c:if test="${not empty dsDangO}">
                        <span class="count-chip">${dsDangO.size()} phòng</span>
                    </c:if>
                </div>

                <div class="table-wrap">
                    <table class="ynwa-table">
                        <thead>
                            <tr>
                                <th>Mã ĐP</th>
                                <th>Khách hàng</th>
                                <th>Phòng</th>
                                <th>Đã nhận phòng</th>
                                <th>Trả dự kiến</th>
                                <th class="num-col">Dịch vụ đã gọi</th>
                                <th>Tình trạng</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsDangO}">
                                    <tr>
                                        <td colspan="8" class="empty" style="text-align: center; padding: 34px; color: var(--text-muted);">
                                            Hiện không có khách nào đang lưu trú.
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="b" items="${dsDangO}">
                                        <tr>
                                            <td><span class="order-id">#${b.id}</span></td>
                                            <td>
                                                <strong><c:out value="${b.hoTen}"/></strong>
                                                <c:if test="${not empty b.sdt}">
                                                    <span class="sub-text"><c:out value="${b.sdt}"/></span>
                                                </c:if>
                                            </td>
                                            <td><span class="room-badge">${b.soPhong}</span></td>
                                            <td style="white-space: nowrap;">${b.ngayDenHienThi}</td>
                                            <td style="white-space: nowrap;">${b.ngayDiHienThi}</td>
                                            <td class="num-col"><strong><fmt:formatNumber value="${b.tienDichVu}" pattern="#,##0"/> đ</strong></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${b.quaHanTra}">
                                                        <span class="status-pill st-late">Quá hạn trả phòng</span>
                                                    </c:when>
                                                    <c:when test="${b.denHanTra}">
                                                        <span class="status-pill st-due">Trả phòng hôm nay</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-pill st-ok">Đang lưu trú</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <a href="<%= prefix %>/goidichvu?datPhongId=${b.id}" class="btn-dark-ynwa">+ Dịch vụ</a>
                                                    <form action="${base}" method="post" style="display:inline;"
                                                          data-so-phong="<c:out value='${b.soPhong}'/>"
                                                          onsubmit="return confirm('Xác nhận Check-out phòng ' + this.dataset.soPhong + ' và lập hoá đơn thanh toán?')">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="checkout">
                                                        <input type="hidden" name="id" value="${b.id}">
                                                        <button type="submit" class="btn-checkout-ynwa">Check-out</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>

</div>
</body>
</html>
