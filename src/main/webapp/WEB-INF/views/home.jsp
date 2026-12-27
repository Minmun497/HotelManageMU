<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    User u = (User) session.getAttribute("user");
    String vaiTro = (u != null && u.getVaiTro() != null) ? u.getVaiTro() : "";
    boolean quanLy = "QUAN_LY".equals(vaiTro);
    boolean leTan = "LE_TAN".equals(vaiTro);
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : (leTan ? "/letan" : ""));

    if (quanLy || leTan) {
        String trang = request.getParameter("trang");
        if ("hoadon".equals(trang)) { response.sendRedirect(prefix + "/hoadon"); return; }
        if ("checkin".equals(trang)) { response.sendRedirect(prefix + "/checkin"); return; }
        if ("sodophong".equals(trang)) { response.sendRedirect(prefix + "/sodophong"); return; }
        if ("phong".equals(trang)) { response.sendRedirect(prefix + "/phong"); return; }
        if ("datphong".equals(trang)) { response.sendRedirect(prefix + "/datphong"); return; }
        if ("khachhang".equals(trang)) { response.sendRedirect(prefix + "/khachhang"); return; }
        if ("dichvu".equals(trang)) { response.sendRedirect(prefix + "/dichvu"); return; }
        if ("baocao".equals(trang) && quanLy) { response.sendRedirect(prefix + "/baocao"); return; }
        if ("nhanvien".equals(trang) && quanLy) { response.sendRedirect(prefix + "/nhanvien"); return; }
    }

    String tenHienThi = (u != null && u.getTenDangNhap() != null) ? u.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="vaiTro" value="${sessionScope.user != null ? sessionScope.user.vaiTro : ''}"/>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:choose><c:when test="${vaiTro == 'QUAN_LY'}">Bảng điều khiển quản lý</c:when><c:when test="${vaiTro == 'LE_TAN'}">Quầy lễ tân</c:when><c:when test="${vaiTro == 'KHACH_HANG'}">Trang chủ khách hàng</c:when><c:otherwise>Trang chủ</c:otherwise></c:choose> - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="${ctx}/static/css/style.css?v=4">
    <style>
        /* Nút bấm đồng bộ trực tiếp trong home.jsp (không phụ thuộc cache style.css) */
        .topbar a.btn,
        .topbar a.btn:link,
        .topbar a.btn:visited {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 36px;
            padding: 0 16px;
            margin-left: 0;
            border-radius: 9px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: #FFFFFF;
            color: var(--espresso-800, #2E2219);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            text-decoration: none;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: none;
            transition: var(--transition, all 0.22s ease);
        }
        .topbar a.btn:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            text-decoration: none;
            transform: none;
            box-shadow: none;
        }

        .btn-primary-ynwa,
        a.btn-primary-ynwa,
        a.btn-primary-ynwa:link,
        a.btn-primary-ynwa:visited {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
            height: 38px;
            padding: 0 18px;
            margin-left: 0;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500, #B68D65) 0%, var(--sand-600, #8F6844) 100%);
            color: #FFFFFF;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            font-weight: 700;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0.01em;
            text-decoration: none;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.22);
            transition: var(--transition, all 0.22s ease);
        }
        .btn-primary-ynwa:hover,
        a.btn-primary-ynwa:hover {
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }

        .btn-outline-ynwa,
        a.btn-outline-ynwa,
        a.btn-outline-ynwa:link,
        a.btn-outline-ynwa:visited {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 38px;
            padding: 0 15px;
            margin-left: 0;
            border-radius: 10px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: #FFFFFF;
            color: var(--espresso-800, #2E2219);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            text-decoration: none;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: none;
            transition: var(--transition, all 0.22s ease);
        }
        .btn-outline-ynwa:hover,
        a.btn-outline-ynwa:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            text-decoration: none;
            transform: none;
            box-shadow: none;
        }

        .btn-row,
        a.btn-row,
        a.btn-row:link,
        a.btn-row:visited {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            font-size: 12.5px;
        }

        /* Header trong panel (fix icon $ và chip hóa đơn bị rơi hàng) */
        .panel-head-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
            padding-bottom: 14px;
            margin-bottom: 16px;
        }
        .head-title-wrap {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .head-icon {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            background: var(--sand-100, #F4EDE4);
            color: var(--espresso-800, #2E2219);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .panel .panel-head-row h3 {
            margin: 0;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 16.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .count-chip {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            border-radius: 999px;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            color: var(--espresso-800, #2E2219);
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Hero header tổng quan */
        .dash-hero {
            padding: 20px 26px;
            background: linear-gradient(125deg, #FFFFFF 0%, #FBF8F3 100%);
            border-left: 4px solid var(--sand-500, #B68D65);
        }
        .dash-hero .toolbar {
            margin-bottom: 0;
        }
        .dash-hero h3 {
            font-size: 20px;
            margin: 2px 0 0;
        }
        .dash-hero-actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        /* Lưới 4 thẻ KPI */
        .stats-kpi {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 16px;
            margin-bottom: 20px;
        }
        .kpi-card {
            background: var(--surface, #FFFFFF);
            border: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
            border-top: 3px solid var(--sand-500, #B68D65);
            border-radius: var(--radius-lg, 14px);
            padding: 18px 20px;
            box-shadow: var(--shadow-sm, 0 2px 10px rgba(22, 16, 12, 0.04));
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: var(--transition, all 0.22s ease);
        }
        .kpi-card:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md, 0 10px 30px rgba(22, 16, 12, 0.08));
        }
        .kpi-card--ok { border-top-color: #16A34A; }
        .kpi-card--info { border-top-color: #2563EB; }
        .kpi-card--warn { border-top-color: #D97706; }
        .kpi-card--gold { border-top-color: var(--sand-500, #B68D65); }

        .kpi-head {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 10px;
        }
        .kpi-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--text-muted, #76695E);
            line-height: 1.35;
        }
        .kpi-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .kpi-icon--ok { background: var(--ok-bg, #E6F6EC); color: var(--ok-text, #166534); }
        .kpi-icon--info { background: var(--info-bg, #E8F1FD); color: var(--info-text, #1D4ED8); }
        .kpi-icon--warn { background: var(--warn-bg, #FEF5DC); color: var(--warn-text, #92400E); }
        .kpi-icon--gold { background: var(--sand-100, #F4EDE4); color: var(--sand-600, #8F6844); }

        .kpi-num {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: clamp(24px, 1.9vw, 30px);
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            letter-spacing: -0.025em;
            line-height: 1.15;
            font-variant-numeric: tabular-nums;
            margin-bottom: 6px;
        }
        .kpi-sub {
            font-size: 12.5px;
            color: var(--text-muted, #76695E);
            line-height: 1.35;
        }

        /* Chi tiết doanh thu */
        .revenue-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 12px;
            margin-top: 12px;
        }
        .rev-tile {
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            border-left: 3px solid var(--sand-400, #C9A58E);
            border-radius: 10px;
            padding: 15px 16px;
            transition: var(--transition, all 0.22s ease);
        }
        .rev-tile:hover {
            background: #FFFFFF;
            border-color: var(--sand-400, #C9A58E);
        }
        .rev-tile--room { border-left-color: #2563EB; }
        .rev-tile--service { border-left-color: #16A34A; }
        .rev-tile--discount { border-left-color: #D97706; }
        .rev-tile .num {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: clamp(19px, 1.5vw, 23px);
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
            font-variant-numeric: tabular-nums;
            line-height: 1.2;
        }
        .rev-tile .label {
            font-size: 12.5px;
            color: var(--text-muted, #76695E);
            margin-top: 5px;
        }

        /* Tình trạng phòng: 5 ô 1 hàng (không bị rớt ô Bảo trì) */
        .room-panel-head {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 10px;
        }
        .room-panel-head h3 {
            margin: 0;
        }
        .room-total-chip {
            display: inline-flex;
            align-items: center;
            padding: 3px 10px;
            border-radius: 999px;
            background: var(--sand-100, #F4EDE4);
            border: 1px solid var(--sand-200, #EADBCB);
            color: var(--espresso-800, #2E2219);
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }
        .room-bar {
            display: flex;
            gap: 3px;
            height: 7px;
            border-radius: 99px;
            background: var(--sand-100, #F4EDE4);
            overflow: hidden;
            margin-bottom: 14px;
        }
        .room-bar span {
            height: 100%;
            border-radius: 99px;
            min-width: 6px;
        }
        .room-bar .bar-ok { background: #22C55E; }
        .room-bar .bar-info { background: #3B82F6; }
        .room-bar .bar-warn { background: #F59E0B; }
        .room-bar .bar-err { background: #EF4444; }

        .room-grid-5 {
            display: grid;
            grid-template-columns: repeat(5, minmax(0, 1fr));
            gap: 9px;
        }
        .room-grid-4 {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 12px;
        }
        .room-tile {
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            padding: 13px 11px;
            transition: var(--transition, all 0.22s ease);
        }
        .room-tile:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(22, 16, 12, 0.06);
        }
        .room-tile--ok { background: #F3FBF6; border-color: #C7EBD3; }
        .room-tile--info { background: #F3F8FE; border-color: #C5DCFA; }
        .room-tile--warn { background: #FFFBF0; border-color: #F6DFA0; }
        .room-tile--err { background: #FEF5F5; border-color: #F4CECE; }
        .room-tile .num {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 24px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            font-variant-numeric: tabular-nums;
            line-height: 1.15;
        }
        .room-tile .label {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 12px;
            font-weight: 500;
            color: var(--text-body, #3A3028);
            margin-top: 6px;
            line-height: 1.25;
        }
        .status-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            flex-shrink: 0;
        }
        .dot-total { background: var(--espresso-700, #4A3525); }
        .dot-ok { background: #16A34A; }
        .dot-info { background: #2563EB; }
        .dot-warn { background: #D97706; }
        .dot-err { background: #DC2626; }

        /* Thao tác nhanh dạng thẻ icon */
        .quick-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(168px, 1fr));
            gap: 10px;
        }
        .quick-card,
        a.quick-card,
        a.quick-card:link,
        a.quick-card:visited {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 14px;
            background: var(--sand-50, #FAF7F2);
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 11px;
            text-decoration: none;
            color: var(--espresso-800, #2E2219);
            font-size: 13px;
            font-weight: 600;
            transition: var(--transition, all 0.22s ease);
        }
        .quick-card svg {
            color: var(--sand-600, #8F6844);
            flex-shrink: 0;
            transition: var(--transition, all 0.22s ease);
        }
        .quick-card:hover {
            background: #FFFFFF;
            border-color: var(--sand-500, #B68D65);
            color: var(--espresso-950, #16100C);
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.14);
        }
        .quick-card:hover svg {
            color: var(--espresso-800, #2E2219);
        }
        .quick-card--danger:hover {
            background: #FFF6F6;
            border-color: #E28681;
            color: #912018;
        }
        .quick-card--danger:hover svg {
            color: #B42318;
        }

        /* Chấm trạng thái trong badge bảng */
        .table-responsive .badge.b-wait::before,
        .table-responsive .badge.b-ok::before,
        .table-responsive .badge.b-in::before,
        .table-responsive .badge.b-out::before,
        .table-responsive .badge.b-cancel::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
            display: inline-block;
            flex-shrink: 0;
        }

        /* Responsive */
        @media (max-width: 1260px) {
            .two-col-panels {
                grid-template-columns: 1fr;
            }
        }
        @media (max-width: 1120px) {
            .stats-kpi,
            .revenue-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }
        @media (max-width: 720px) {
            .room-grid-5 {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
            .room-grid-4 {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }
        @media (max-width: 560px) {
            .stats-kpi,
            .revenue-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2><c:choose><c:when test="${vaiTro == 'QUAN_LY'}">Bảng điều khiển quản lý</c:when><c:when test="${vaiTro == 'LE_TAN'}">Quầy lễ tân</c:when><c:when test="${vaiTro == 'KHACH_HANG'}">Trang chủ khách hàng</c:when><c:otherwise>Trang chủ</c:otherwise></c:choose></h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><%= tenHienThi %> &bull; <c:choose><c:when test="${vaiTro == 'QUAN_LY'}">Quản lý</c:when><c:when test="${vaiTro == 'LE_TAN'}">Lễ tân</c:when><c:when test="${vaiTro == 'KHACH_HANG'}">Khách hàng</c:when><c:otherwise>Không xác định</c:otherwise></c:choose></span>
                </div>
                <a href="${ctx}/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">
            <c:choose>
                <c:when test="${vaiTro == 'QUAN_LY'}">
                    <c:if test="${not empty loiDashboard}">
                        <div class="alert-box alert-box--error"><c:out value="${loiDashboard}"/></div>
                    </c:if>

                    <div class="panel dash-hero">
                        <div class="toolbar">
                            <div>
                                <div class="pretitle">Tổng quan vận hành</div>
                                <h3>Ngày <c:out value="${homNay}"/></h3>
                            </div>
                            <div class="dash-hero-actions">
                                <a href="${ctx}/quanly/sodophong" class="btn-outline-ynwa">Mở sơ đồ phòng</a>
                                <a href="${ctx}/quanly/baocao" class="btn-primary-ynwa">Xem báo cáo</a>
                            </div>
                        </div>
                    </div>

                    <div class="stats-kpi">
                        <div class="kpi-card kpi-card--ok">
                            <div class="kpi-head">
                                <div class="kpi-label">Phòng trống</div>
                                <span class="kpi-icon kpi-icon--ok" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M2 18v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5"/><path d="M4 11V7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v4"/><path d="M2 16h20"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num"><c:out value="${phongTrong}"/></div>
                            <div class="kpi-sub"><c:out value="${dangDonDep}"/> dọn dẹp &middot; <c:out value="${baoTri}"/> bảo trì</div>
                        </div>

                        <div class="kpi-card kpi-card--info">
                            <div class="kpi-head">
                                <div class="kpi-label">Đang lưu trú / đang dùng</div>
                                <span class="kpi-icon kpi-icon--info" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num"><c:out value="${dangLuuTru}"/></div>
                            <div class="kpi-sub"><c:out value="${soCheckIn}"/> check-in &middot; <c:out value="${soCheckOut}"/> check-out hôm nay</div>
                        </div>

                        <div class="kpi-card kpi-card--warn">
                            <div class="kpi-head">
                                <div class="kpi-label">Đặt phòng chờ xác nhận</div>
                                <span class="kpi-icon kpi-icon--warn" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><polyline points="12 7 12 12 15.5 14"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num"><c:out value="${datPhongChoXacNhan}"/></div>
                            <div class="kpi-sub"><c:out value="${giaHanChoXacNhan}"/> yêu cầu gia hạn chờ duyệt</div>
                        </div>

                        <div class="kpi-card kpi-card--gold">
                            <div class="kpi-head">
                                <div class="kpi-label">Doanh thu hôm nay</div>
                                <span class="kpi-icon kpi-icon--gold" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="5" width="20" height="14" rx="2"/><line x1="2" y1="10" x2="22" y2="10"/></svg>
                                </span>
                            </div>
                            <fmt:formatNumber value="${doanhThuHomNay}" pattern="#,##0" var="dtHomNayStr"/>
                            <div class="kpi-num"><c:out value="${dtHomNayStr}"/> đ</div>
                            <div class="kpi-sub">Không trừ tiền cọc</div>
                        </div>
                    </div>

                    <div class="panel">
                        <div class="panel-head-row" style="margin-bottom: 4px; padding-bottom: 12px;">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
                                </span>
                                <div>
                                    <div class="pretitle" style="margin-bottom: 2px;">Tài chính trong ngày</div>
                                    <h3>Chi tiết doanh thu hôm nay</h3>
                                </div>
                            </div>
                            <span class="count-chip"><c:out value="${chiTietDoanhThu.soHoaDon}"/> hóa đơn</span>
                        </div>
                        <div class="revenue-grid">
                            <div class="rev-tile">
                                <div class="num"><c:out value="${chiTietDoanhThu.soHoaDon}"/></div>
                                <div class="label">Số hóa đơn đã thanh toán</div>
                            </div>
                            <div class="rev-tile rev-tile--room">
                                <fmt:formatNumber value="${chiTietDoanhThu.tienPhong}" pattern="#,##0" var="dtPhongStr"/>
                                <div class="num"><c:out value="${dtPhongStr}"/> đ</div>
                                <div class="label">Tiền phòng</div>
                            </div>
                            <div class="rev-tile rev-tile--service">
                                <fmt:formatNumber value="${chiTietDoanhThu.tienDichVu}" pattern="#,##0" var="dtDvStr"/>
                                <div class="num"><c:out value="${dtDvStr}"/> đ</div>
                                <div class="label">Tiền dịch vụ</div>
                            </div>
                            <div class="rev-tile rev-tile--discount">
                                <fmt:formatNumber value="${chiTietDoanhThu.giamGia}" pattern="#,##0" var="dtGiamStr"/>
                                <div class="num"><c:out value="${dtGiamStr}"/> đ</div>
                                <div class="label">Giảm giá</div>
                            </div>
                        </div>
                    </div>

                    <div class="two-col-panels">
                        <div class="panel">
                            <div class="room-panel-head">
                                <h3>Phòng ở (qua đêm)</h3>
                                <span class="room-total-chip"><c:out value="${phongO.tong}"/> phòng</span>
                            </div>
                            <div class="room-bar">
                                <c:if test="${phongO.trong > 0}"><span class="bar-ok" style="flex: ${phongO.trong} 1 0%;" title="Trống: ${phongO.trong}"></span></c:if>
                                <c:if test="${phongO.dangO > 0}"><span class="bar-info" style="flex: ${phongO.dangO} 1 0%;" title="Đang ở: ${phongO.dangO}"></span></c:if>
                                <c:if test="${phongO.dangDonDep > 0}"><span class="bar-warn" style="flex: ${phongO.dangDonDep} 1 0%;" title="Đang dọn dẹp: ${phongO.dangDonDep}"></span></c:if>
                                <c:if test="${phongO.baoTri > 0}"><span class="bar-err" style="flex: ${phongO.baoTri} 1 0%;" title="Bảo trì: ${phongO.baoTri}"></span></c:if>
                            </div>
                            <div class="room-grid-5">
                                <div class="room-tile">
                                    <div class="num"><c:out value="${phongO.tong}"/></div>
                                    <div class="label"><span class="status-dot dot-total"></span>Tổng số</div>
                                </div>
                                <div class="room-tile room-tile--ok">
                                    <div class="num"><c:out value="${phongO.trong}"/></div>
                                    <div class="label"><span class="status-dot dot-ok"></span>Trống</div>
                                </div>
                                <div class="room-tile room-tile--info">
                                    <div class="num"><c:out value="${phongO.dangO}"/></div>
                                    <div class="label"><span class="status-dot dot-info"></span>Đang ở</div>
                                </div>
                                <div class="room-tile room-tile--warn">
                                    <div class="num"><c:out value="${phongO.dangDonDep}"/></div>
                                    <div class="label"><span class="status-dot dot-warn"></span>Đang dọn dẹp</div>
                                </div>
                                <div class="room-tile room-tile--err">
                                    <div class="num"><c:out value="${phongO.baoTri}"/></div>
                                    <div class="label"><span class="status-dot dot-err"></span>Bảo trì</div>
                                </div>
                            </div>
                        </div>

                        <div class="panel">
                            <div class="room-panel-head">
                                <h3>Phòng họp (theo giờ)</h3>
                                <span class="room-total-chip"><c:out value="${phongHop.tong}"/> phòng</span>
                            </div>
                            <div class="room-bar">
                                <c:if test="${phongHop.trong > 0}"><span class="bar-ok" style="flex: ${phongHop.trong} 1 0%;" title="Trống: ${phongHop.trong}"></span></c:if>
                                <c:if test="${phongHop.dangO > 0}"><span class="bar-info" style="flex: ${phongHop.dangO} 1 0%;" title="Đang sử dụng: ${phongHop.dangO}"></span></c:if>
                                <c:if test="${phongHop.dangDonDep > 0}"><span class="bar-warn" style="flex: ${phongHop.dangDonDep} 1 0%;" title="Đang dọn dẹp: ${phongHop.dangDonDep}"></span></c:if>
                                <c:if test="${phongHop.baoTri > 0}"><span class="bar-err" style="flex: ${phongHop.baoTri} 1 0%;" title="Bảo trì: ${phongHop.baoTri}"></span></c:if>
                            </div>
                            <div class="room-grid-5">
                                <div class="room-tile">
                                    <div class="num"><c:out value="${phongHop.tong}"/></div>
                                    <div class="label"><span class="status-dot dot-total"></span>Tổng số</div>
                                </div>
                                <div class="room-tile room-tile--ok">
                                    <div class="num"><c:out value="${phongHop.trong}"/></div>
                                    <div class="label"><span class="status-dot dot-ok"></span>Trống</div>
                                </div>
                                <div class="room-tile room-tile--info">
                                    <div class="num"><c:out value="${phongHop.dangO}"/></div>
                                    <div class="label"><span class="status-dot dot-info"></span>Đang sử dụng</div>
                                </div>
                                <div class="room-tile room-tile--warn">
                                    <div class="num"><c:out value="${phongHop.dangDonDep}"/></div>
                                    <div class="label"><span class="status-dot dot-warn"></span>Đang dọn dẹp</div>
                                </div>
                                <div class="room-tile room-tile--err">
                                    <div class="num"><c:out value="${phongHop.baoTri}"/></div>
                                    <div class="label"><span class="status-dot dot-err"></span>Bảo trì</div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="panel">
                        <h3>Thao tác nhanh</h3>
                        <div class="quick-grid">
                            <a href="${ctx}/quanly/sodophong" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/></svg>
                                <span>Sơ đồ phòng</span>
                            </a>
                            <a href="${ctx}/quanly/datphong" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                                <span>Tạo đặt phòng</span>
                            </a>
                            <a href="${ctx}/quanly/checkin" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/></svg>
                                <span>Check-in / Check-out</span>
                            </a>
                            <a href="${ctx}/quanly/khachhang" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><line x1="19" y1="8" x2="19" y2="14"/><line x1="16" y1="11" x2="22" y2="11"/></svg>
                                <span>Thêm khách hàng</span>
                            </a>
                            <a href="${ctx}/quanly/hoadon" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M4 2v20l3-2 3 2 2-2 2 2 3-2 3 2V2l-3 2-3-2-2 2-2-2-3 2z"/><line x1="8" y1="10" x2="16" y2="10"/><line x1="8" y1="14" x2="13" y2="14"/></svg>
                                <span>Tạo hoá đơn</span>
                            </a>
                            <a href="${ctx}/quanly/baocao" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>
                                <span>Báo cáo doanh thu</span>
                            </a>
                        </div>
                    </div>

                    <div class="panel">
                        <div class="panel-head-row" style="margin-bottom: 12px;">
                            <div class="head-title-wrap">
                                <div>
                                    <div class="pretitle" style="margin-bottom: 2px;">Hoạt động mới nhất</div>
                                    <h3>Đặt phòng gần đây</h3>
                                </div>
                            </div>
                            <a href="${ctx}/quanly/datphong" class="btn-outline-ynwa btn-row">Xem tất cả &raquo;</a>
                        </div>
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Mã</th>
                                        <th>Khách hàng</th>
                                        <th>Phòng</th>
                                        <th>Ngày đến</th>
                                        <th>Ngày đi</th>
                                        <th>Nguồn</th>
                                        <th>Trạng thái</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty dsDatPhongGanDay}">
                                            <tr><td colspan="7" class="empty">Chưa có dữ liệu đặt phòng</td></tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="dp" items="${dsDatPhongGanDay}">
                                                <tr>
                                                    <td><strong>#${dp.id}</strong></td>
                                                    <td>
                                                        <strong><c:out value="${dp.hoTen}"/></strong>
                                                        <c:if test="${not empty dp.sdt}">
                                                            <span class="sub-meta"><c:out value="${dp.sdt}"/></span>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <strong><c:out value="${dp.soPhong}"/></strong>
                                                        <span class="sub-meta"><c:out value="${dp.tenLoai}"/></span>
                                                    </td>
                                                    <td style="white-space: nowrap;">
                                                        <c:if test="${dp.ngayDen != null}">
                                                            <fmt:formatDate value="${dp.ngayDen}" pattern="dd/MM/yyyy HH:mm"/>
                                                        </c:if>
                                                    </td>
                                                    <td style="white-space: nowrap;">
                                                        <c:if test="${dp.ngayDi != null}">
                                                            <fmt:formatDate value="${dp.ngayDi}" pattern="dd/MM/yyyy HH:mm"/>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <span class="badge b-src">
                                                            <c:choose>
                                                                <c:when test="${dp.nguon == 'ONLINE'}">Online</c:when>
                                                                <c:when test="${dp.nguon == 'TRUC_TIEP'}">Trực tiếp</c:when>
                                                                <c:otherwise><c:out value="${dp.nguon}"/></c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${dp.trangThai == 'CHO_XAC_NHAN'}"><span class="badge b-wait">Chờ xác nhận</span></c:when>
                                                            <c:when test="${dp.trangThai == 'DA_XAC_NHAN'}"><span class="badge b-ok">Đã xác nhận</span></c:when>
                                                            <c:when test="${dp.trangThai == 'DA_NHAN_PHONG'}"><span class="badge b-in">Đang lưu trú</span></c:when>
                                                            <c:when test="${dp.trangThai == 'DA_TRA_PHONG'}"><span class="badge b-out">Đã trả phòng</span></c:when>
                                                            <c:when test="${dp.trangThai == 'DA_HUY'}"><span class="badge b-cancel">Đã hủy</span></c:when>
                                                            <c:otherwise><span class="badge b-out"><c:out value="${dp.trangThai}"/></span></c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </c:when>

                <c:when test="${vaiTro == 'LE_TAN'}">
                    <c:if test="${not empty loiDashboard}">
                        <div class="alert-box alert-box--error"><c:out value="${loiDashboard}"/></div>
                    </c:if>

                    <div class="panel dash-hero">
                        <div class="toolbar">
                            <div>
                                <div class="pretitle">Tổng quan vận hành</div>
                                <h3>Ngày <c:out value="${homNay}"/></h3>
                            </div>
                            <div class="dash-hero-actions">
                                <a href="${ctx}/letan/sodophong" class="btn-outline-ynwa">Mở sơ đồ phòng</a>
                            </div>
                        </div>
                    </div>

                    <div class="stats-kpi">
                        <div class="kpi-card kpi-card--ok">
                            <div class="kpi-head">
                                <div class="kpi-label">Khách check-in hôm nay</div>
                                <span class="kpi-icon kpi-icon--ok" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num"><c:out value="${checkInHomNay}"/></div>
                        </div>

                        <div class="kpi-card kpi-card--info">
                            <div class="kpi-head">
                                <div class="kpi-label">Khách check-out hôm nay</div>
                                <span class="kpi-icon kpi-icon--info" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num"><c:out value="${checkOutHomNay}"/></div>
                        </div>

                        <div class="kpi-card kpi-card--warn">
                            <div class="kpi-head">
                                <div class="kpi-label">Đặt phòng chờ xác nhận</div>
                                <span class="kpi-icon kpi-icon--warn" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><polyline points="12 7 12 12 15.5 14"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num"><c:out value="${datPhongChoXacNhan}"/></div>
                        </div>

                        <div class="kpi-card kpi-card--gold">
                            <div class="kpi-head">
                                <div class="kpi-label">Gia hạn chờ xác nhận</div>
                                <span class="kpi-icon kpi-icon--gold" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num"><c:out value="${giaHanChoXacNhan}"/></div>
                        </div>
                    </div>

                    <div class="panel">
                        <div class="room-panel-head">
                            <h3>Tình trạng phòng hiện tại</h3>
                        </div>
                        <div class="room-bar">
                            <c:if test="${phongTrong > 0}"><span class="bar-ok" style="flex: ${phongTrong} 1 0%;" title="Trống: ${phongTrong}"></span></c:if>
                            <c:if test="${dangLuuTru > 0}"><span class="bar-info" style="flex: ${dangLuuTru} 1 0%;" title="Đang ở / đang dùng: ${dangLuuTru}"></span></c:if>
                            <c:if test="${dangDonDep > 0}"><span class="bar-warn" style="flex: ${dangDonDep} 1 0%;" title="Đang dọn dẹp: ${dangDonDep}"></span></c:if>
                            <c:if test="${baoTri > 0}"><span class="bar-err" style="flex: ${baoTri} 1 0%;" title="Bảo trì: ${baoTri}"></span></c:if>
                        </div>
                        <div class="room-grid-4">
                            <div class="room-tile room-tile--ok">
                                <div class="num"><c:out value="${phongTrong}"/></div>
                                <div class="label"><span class="status-dot dot-ok"></span>Phòng trống</div>
                            </div>
                            <div class="room-tile room-tile--info">
                                <div class="num"><c:out value="${dangLuuTru}"/></div>
                                <div class="label"><span class="status-dot dot-info"></span>Đang ở / đang dùng</div>
                            </div>
                            <div class="room-tile room-tile--warn">
                                <div class="num"><c:out value="${dangDonDep}"/></div>
                                <div class="label"><span class="status-dot dot-warn"></span>Đang dọn dẹp</div>
                            </div>
                            <div class="room-tile room-tile--err">
                                <div class="num"><c:out value="${baoTri}"/></div>
                                <div class="label"><span class="status-dot dot-err"></span>Bảo trì</div>
                            </div>
                        </div>
                    </div>

                    <div class="panel">
                        <h3>Thao tác nhanh</h3>
                        <div class="quick-grid">
                            <a href="${ctx}/letan/sodophong" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/></svg>
                                <span>Sơ đồ phòng</span>
                            </a>
                            <a href="${ctx}/letan/datphong" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                                <span>Tạo đặt phòng</span>
                            </a>
                            <a href="${ctx}/letan/checkin" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/></svg>
                                <span>Check-in / Check-out</span>
                            </a>
                            <a href="${ctx}/letan/khachhang" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><line x1="19" y1="8" x2="19" y2="14"/><line x1="16" y1="11" x2="22" y2="11"/></svg>
                                <span>Thêm khách hàng</span>
                            </a>
                            <a href="${ctx}/letan/hoadon" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M4 2v20l3-2 3 2 2-2 2 2 3-2 3 2V2l-3 2-3-2-2 2-2-2-3 2z"/><line x1="8" y1="10" x2="16" y2="10"/><line x1="8" y1="14" x2="13" y2="14"/></svg>
                                <span>Tạo hoá đơn</span>
                            </a>
                        </div>
                    </div>

                    <div class="panel">
                        <div class="panel-head-row" style="margin-bottom: 12px;">
                            <div class="head-title-wrap">
                                <div>
                                    <div class="pretitle" style="margin-bottom: 2px;">Hoạt động mới nhất</div>
                                    <h3>Đặt phòng gần đây</h3>
                                </div>
                            </div>
                            <a href="${ctx}/letan/datphong" class="btn-outline-ynwa btn-row">Xem tất cả &raquo;</a>
                        </div>
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Mã</th>
                                        <th>Khách hàng</th>
                                        <th>Phòng</th>
                                        <th>Ngày đến</th>
                                        <th>Ngày đi</th>
                                        <th>Nguồn</th>
                                        <th>Trạng thái</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty dsDatPhongGanDay}">
                                            <tr><td colspan="7" class="empty">Chưa có dữ liệu đặt phòng</td></tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="dp" items="${dsDatPhongGanDay}">
                                                <tr>
                                                    <td><strong>#${dp.id}</strong></td>
                                                    <td>
                                                        <strong><c:out value="${dp.hoTen}"/></strong>
                                                        <c:if test="${not empty dp.sdt}">
                                                            <span class="sub-meta"><c:out value="${dp.sdt}"/></span>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <strong><c:out value="${dp.soPhong}"/></strong>
                                                        <span class="sub-meta"><c:out value="${dp.tenLoai}"/></span>
                                                    </td>
                                                    <td style="white-space: nowrap;">
                                                        <c:if test="${dp.ngayDen != null}">
                                                            <fmt:formatDate value="${dp.ngayDen}" pattern="dd/MM/yyyy HH:mm"/>
                                                        </c:if>
                                                    </td>
                                                    <td style="white-space: nowrap;">
                                                        <c:if test="${dp.ngayDi != null}">
                                                            <fmt:formatDate value="${dp.ngayDi}" pattern="dd/MM/yyyy HH:mm"/>
                                                        </c:if>
                                                    </td>
                                                    <td>
                                                        <span class="badge b-src">
                                                            <c:choose>
                                                                <c:when test="${dp.nguon == 'ONLINE'}">Online</c:when>
                                                                <c:when test="${dp.nguon == 'TRUC_TIEP'}">Trực tiếp</c:when>
                                                                <c:otherwise><c:out value="${dp.nguon}"/></c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${dp.trangThai == 'CHO_XAC_NHAN'}"><span class="badge b-wait">Chờ xác nhận</span></c:when>
                                                            <c:when test="${dp.trangThai == 'DA_XAC_NHAN'}"><span class="badge b-ok">Đã xác nhận</span></c:when>
                                                            <c:when test="${dp.trangThai == 'DA_NHAN_PHONG'}"><span class="badge b-in">Đang lưu trú</span></c:when>
                                                            <c:when test="${dp.trangThai == 'DA_TRA_PHONG'}"><span class="badge b-out">Đã trả phòng</span></c:when>
                                                            <c:when test="${dp.trangThai == 'DA_HUY'}"><span class="badge b-cancel">Đã hủy</span></c:when>
                                                            <c:otherwise><span class="badge b-out"><c:out value="${dp.trangThai}"/></span></c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </c:when>

                <c:when test="${vaiTro == 'KHACH_HANG'}">
                    <div class="panel dash-hero" style="padding: 24px 28px;">
                        <div class="toolbar">
                            <div>
                                <div class="pretitle">Cổng thông tin khách hàng</div>
                                <h3 style="margin-bottom: 4px;">Xin chào, <c:out value="${sessionScope.user.tenDangNhap}"/></h3>
                                <c:if test="${not empty homNay}">
                                    <div class="note-small">Ngày <c:out value="${homNay}"/></div>
                                </c:if>
                            </div>
                            <div class="dash-hero-actions">
                                <a href="${ctx}/khach/phongtrong" class="btn-primary-ynwa">Tìm phòng trống</a>
                                <a href="${ctx}/khach/datphong" class="btn-outline-ynwa">Đặt phòng của tôi</a>
                            </div>
                        </div>
                    </div>

                    <div class="panel">
                        <h3>Thao tác nhanh</h3>
                        <div class="quick-grid">
                            <a href="${ctx}/khach/phongtrong" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M2 18v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5"/><path d="M4 11V7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v4"/><path d="M2 16h20"/></svg>
                                <span>Tìm phòng trống</span>
                            </a>
                            <a href="${ctx}/khach/datphong" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                                <span>Đặt phòng của tôi</span>
                            </a>
                            <a href="${ctx}/khach/hoso" class="quick-card">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="4"/><path d="M4 20a8 8 0 0 1 16 0"/></svg>
                                <span>Hồ sơ cá nhân</span>
                            </a>
                            <a href="${ctx}/logout" class="quick-card quick-card--danger">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                                <span>Đăng xuất</span>
                            </a>
                        </div>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="panel" style="padding: 24px 28px;">
                        <h3>Không xác định vai trò tài khoản</h3>
                        <p style="margin-bottom: 14px;">Vui lòng đăng xuất và đăng nhập lại.</p>
                        <a href="${ctx}/logout" class="btn-primary-ynwa">Đăng xuất</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

</div>
</body>
</html>
