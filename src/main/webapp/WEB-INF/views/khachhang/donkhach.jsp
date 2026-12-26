<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "K";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Đơn đặt phòng của tôi - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        /* Thông báo */
        .alert-box {
            display: flex;
            align-items: center;
            gap: 10px;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            font-size: 13.5px;
            font-weight: 500;
        }
        .alert-err {
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
        }
        .alert-ok {
            background: var(--ok-bg, #E8F8EE);
            color: var(--ok-text, #166534);
            border: 1px solid #B7E4C7;
        }

        /* Thống kê nhanh */
        .kpi-strip {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));
            gap: 14px;
            margin-bottom: 20px;
        }
        .kpi-card {
            background: #FFFFFF;
            border: 1px solid var(--border-hairline);
            border-top: 3px solid var(--sand-400);
            border-radius: 14px;
            padding: 16px 18px;
            box-shadow: var(--shadow-sm);
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        .kpi-card.is-cho { border-top-color: #D97706; }
        .kpi-card.is-xong { border-top-color: #16A34A; }
        .kpi-card.is-huy { border-top-color: #DC2626; }
        .kpi-label {
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-muted);
        }
        .kpi-num {
            font-family: var(--font-2);
            font-size: 26px;
            font-weight: 800;
            color: var(--espresso-900);
            line-height: 1.15;
            font-variant-numeric: tabular-nums;
        }

        /* Thanh công cụ & chip lọc */
        .panel-toolbar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            padding-bottom: 16px;
            margin-bottom: 16px;
            border-bottom: 1px solid var(--border-hairline);
        }
        .filter-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }
        .filter-chip {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 7px 14px;
            border-radius: 999px;
            border: 1.5px solid var(--sand-200);
            background: var(--sand-50);
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            cursor: pointer;
            transition: var(--transition);
        }
        .filter-chip:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }
        .filter-chip.active {
            background: var(--espresso-800);
            border-color: var(--espresso-800);
            color: #FFFFFF;
        }

        /* Nút bấm */
        .btn-primary-ynwa {
            height: 40px;
            padding: 0 20px;
            border-radius: 10px;
            border: 1.5px solid var(--espresso-800);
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
            gap: 6px;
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

        .btn-action-outline {
            height: 34px;
            padding: 0 14px;
            border-radius: 8px;
            border: 1.5px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            text-decoration: none;
            text-transform: none;
            letter-spacing: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            box-shadow: none;
            transition: var(--transition);
        }
        .btn-action-outline:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }
        .btn-cancel-danger {
            border-color: #F2B8B5;
            background: #FFF6F6;
            color: #B42318;
        }
        .btn-cancel-danger:hover {
            background: #FEE4E2;
            border-color: #E28681;
            color: #912018;
        }

        /* Bảng đơn đặt phòng */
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
        .ynwa-table tbody tr:last-child td {
            border-bottom: none;
        }
        .ynwa-table tbody tr:hover {
            background: #FCFAF7;
        }
        .ynwa-table tbody tr.is-hidden {
            display: none;
        }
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
        .room-badge {
            display: inline-flex;
            align-items: center;
            padding: 4px 10px;
            border-radius: 8px;
            background: var(--sand-100);
            color: var(--espresso-900);
            font-family: var(--font-2);
            font-weight: 800;
            font-size: 13px;
        }
        .date-cell {
            white-space: nowrap;
            font-variant-numeric: tabular-nums;
            color: var(--espresso-800);
        }

        /* Badge trạng thái */
        .status-pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 11px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }
        .st-cho { background: #FEF3C7; color: #92400E; }
        .st-xacnhan { background: var(--info-bg, #EAF2FF); color: var(--info-text, #1E40AF); }
        .st-dango { background: var(--ok-bg, #E8F8EE); color: var(--ok-text, #166534); }
        .st-datra { background: var(--sand-100, #F2EAE0); color: var(--espresso-800, #3A2A1E); }
        .st-huy { background: #FBEAEA; color: #A61B1B; }
        .st-khac { background: var(--muted-bg, #EFECE8); color: var(--muted-text, #5F544A); }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 52px 24px;
            color: var(--text-muted);
        }
        .empty-icon {
            width: 56px;
            height: 56px;
            margin: 0 auto 14px;
            border-radius: 50%;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--sand-500);
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .empty-state h3 {
            margin: 0 0 6px;
            font-family: var(--font-2);
            font-size: 17px;
            color: var(--espresso-900);
        }
        .empty-state p {
            margin: 0 0 18px;
            font-size: 13.5px;
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Đơn đặt phòng của tôi</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; Khách hàng</span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-box alert-err"><c:out value="${loi}"/></div>
            </c:if>

            <c:if test="${param.dat == 'ok'}">
                <div class="alert-box alert-ok">Đã gửi yêu cầu, vui lòng chờ lễ tân xác nhận.</div>
            </c:if>

            <c:if test="${not empty dsDatPhong}">
                <c:set var="cntTong" value="${dsDatPhong.size()}" />
                <c:set var="cntCho" value="0" />
                <c:set var="cntXong" value="0" />
                <c:set var="cntHuy" value="0" />
                <c:forEach var="item" items="${dsDatPhong}">
                    <c:if test="${item.trangThai == 'CHO_XAC_NHAN'}"><c:set var="cntCho" value="${cntCho + 1}" /></c:if>
                    <c:if test="${item.trangThai == 'DA_TRA_PHONG'}"><c:set var="cntXong" value="${cntXong + 1}" /></c:if>
                    <c:if test="${item.trangThai == 'DA_HUY' or item.trangThai == 'HUY'}"><c:set var="cntHuy" value="${cntHuy + 1}" /></c:if>
                </c:forEach>

                <div class="kpi-strip">
                    <div class="kpi-card">
                        <span class="kpi-label">Tổng số đơn</span>
                        <span class="kpi-num">${cntTong}</span>
                    </div>
                    <div class="kpi-card is-cho">
                        <span class="kpi-label">Chờ xác nhận</span>
                        <span class="kpi-num">${cntCho}</span>
                    </div>
                    <div class="kpi-card is-xong">
                        <span class="kpi-label">Đã trả phòng</span>
                        <span class="kpi-num">${cntXong}</span>
                    </div>
                    <div class="kpi-card is-huy">
                        <span class="kpi-label">Đã hủy</span>
                        <span class="kpi-num">${cntHuy}</span>
                    </div>
                </div>
            </c:if>

            <div class="panel">
                <div class="panel-toolbar">
                    <div class="filter-bar">
                        <button type="button" class="filter-chip active" onclick="locDon('ALL', this)">Tất cả</button>
                        <button type="button" class="filter-chip" onclick="locDon('CHO_XAC_NHAN', this)">Chờ xác nhận</button>
                        <button type="button" class="filter-chip" onclick="locDon('DA_XAC_NHAN', this)">Đã xác nhận</button>
                        <button type="button" class="filter-chip" onclick="locDon('DANG_O', this)">Đang ở</button>
                        <button type="button" class="filter-chip" onclick="locDon('DA_TRA_PHONG', this)">Đã trả phòng</button>
                        <button type="button" class="filter-chip" onclick="locDon('DA_HUY', this)">Đã hủy</button>
                    </div>
                    <a href="${base}?action=dat" class="btn-primary-ynwa">+ Đặt phòng mới</a>
                </div>

                <c:if test="${empty dsDatPhong}">
                    <div class="empty-state">
                        <div class="empty-icon">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/>
                            </svg>
                        </div>
                        <h3>Chưa có đơn đặt phòng nào</h3>
                        <p>Hãy chọn thời gian lưu trú và tìm phòng trống phù hợp cho chuyến đi của bạn.</p>
                        <a href="${base}?action=dat" class="btn-primary-ynwa">+ Đặt phòng mới</a>
                    </div>
                </c:if>

                <c:if test="${not empty dsDatPhong}">
                    <div class="table-wrap">
                        <table class="ynwa-table">
                            <thead>
                                <tr>
                                    <th>Mã</th>
                                    <th>Phòng</th>
                                    <th>Ngày đến</th>
                                    <th>Ngày đi</th>
                                    <th class="num-col">Tiền cọc</th>
                                    <th>Trạng thái</th>
                                    <th style="text-align: right;">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody id="bookingTableBody">
                                <c:forEach var="b" items="${dsDatPhong}">
                                    <c:set var="lopTrangThai" value="st-khac"/>
                                    <c:choose>
                                        <c:when test="${b.trangThai == 'CHO_XAC_NHAN'}"><c:set var="lopTrangThai" value="st-cho"/></c:when>
                                        <c:when test="${b.trangThai == 'DA_XAC_NHAN'}"><c:set var="lopTrangThai" value="st-xacnhan"/></c:when>
                                        <c:when test="${b.trangThai == 'DANG_O'}"><c:set var="lopTrangThai" value="st-dango"/></c:when>
                                        <c:when test="${b.trangThai == 'DA_TRA_PHONG'}"><c:set var="lopTrangThai" value="st-datra"/></c:when>
                                        <c:when test="${b.trangThai == 'DA_HUY' or b.trangThai == 'HUY'}"><c:set var="lopTrangThai" value="st-huy"/></c:when>
                                    </c:choose>
                                    <tr class="booking-row" data-status="<c:out value='${b.trangThai}'/>">
                                        <td><span class="order-id">#${b.id}</span></td>
                                        <td><span class="room-badge"><c:out value="${b.soPhong}"/></span></td>
                                        <td class="date-cell"><c:out value="${b.ngayDenHienThi}"/></td>
                                        <td class="date-cell"><c:out value="${b.ngayDiHienThi}"/></td>
                                        <td class="num-col">
                                            <c:choose>
                                                <c:when test="${b.tienCoc != null}"><fmt:formatNumber value="${b.tienCoc}" pattern="#,##0"/> đ</c:when>
                                                <c:otherwise>0 đ</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td><span class="status-pill ${lopTrangThai}"><c:out value="${b.trangThaiHienThi}"/></span></td>
                                        <td style="text-align: right; white-space: nowrap;">
                                            <c:if test="${b.trangThai == 'CHO_XAC_NHAN'}">
                                                <form action="${base}" method="post" style="display: inline;"
                                                      onsubmit="return confirm('Hủy đơn này?')">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="action" value="huy">
                                                    <input type="hidden" name="id" value="${b.id}">
                                                    <button type="submit" class="btn-action-outline btn-cancel-danger">Hủy đơn</button>
                                                </form>
                                            </c:if>
                                            <c:if test="${b.trangThai == 'DA_TRA_PHONG'}">
                                                <a href="${pageContext.request.contextPath}/khach/hoadon?datPhongId=${b.id}"
                                                   class="btn-action-outline">Xem hóa đơn</a>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <tr id="noFilterMatchRow" style="display: none;">
                                    <td colspan="7" style="text-align: center; padding: 32px; color: var(--text-muted);">
                                        Không có đơn đặt phòng nào thuộc trạng thái này.
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </c:if>
            </div>

        </div>
    </div>

</div>

<script>
    function locDon(status, btn) {
        var chips = document.querySelectorAll('.filter-chip');
        for (var i = 0; i < chips.length; i++) chips[i].classList.remove('active');
        if (btn) btn.classList.add('active');

        var rows = document.querySelectorAll('.booking-row');
        var visibleCount = 0;
        for (var r = 0; r < rows.length; r++) {
            var st = rows[r].getAttribute('data-status') || '';
            var show = (status === 'ALL')
                || (st === status)
                || (status === 'DA_HUY' && (st === 'HUY' || st === 'DA_HUY'));
            rows[r].classList.toggle('is-hidden', !show);
            if (show) visibleCount++;
        }
        var emptyRow = document.getElementById('noFilterMatchRow');
        if (emptyRow) {
            emptyRow.style.display = (rows.length > 0 && visibleCount === 0) ? 'table-row' : 'none';
        }
    }
</script>
</body>
</html>
