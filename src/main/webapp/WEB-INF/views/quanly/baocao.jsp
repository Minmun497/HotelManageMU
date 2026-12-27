<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";

    User u = (User) session.getAttribute("user");
    String tenHienThi = (u != null && u.getTenDangNhap() != null) ? u.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "Q";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Báo cáo thống kê - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=4">
    <style>
        /* Nút & header đồng bộ trực tiếp (không phụ thuộc cache style.css) */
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
        }

        .btn-primary-ynwa,
        a.btn-primary-ynwa,
        button.btn-primary-ynwa {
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
        a.btn-primary-ynwa:hover,
        button.btn-primary-ynwa:hover {
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }

        .btn-outline-ynwa,
        a.btn-outline-ynwa,
        a.btn-outline-ynwa:link,
        a.btn-outline-ynwa:visited,
        button.btn-outline-ynwa {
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
        a.btn-outline-ynwa:hover,
        button.btn-outline-ynwa:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            text-decoration: none;
        }

        /* Hero & Filter */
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
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .range-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            margin-top: 6px;
            padding: 3px 10px;
            border-radius: 999px;
            background: var(--sand-100, #F4EDE4);
            border: 1px solid var(--sand-200, #EADBCB);
            font-size: 12px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }

        .filter-panel {
            padding: 18px 24px;
        }
        .filter-form {
            display: flex;
            flex-wrap: wrap;
            gap: 14px;
            align-items: flex-end;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            font-size: 12.5px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }
        .form-field input[type="date"] {
            height: 38px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            background: #FCFAF7;
            color: var(--text-dark, #1E1712);
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .form-field input[type="date"]:focus {
            background: #FFFFFF;
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }
        .filter-actions {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        /* Alert */
        .alert-box--error {
            padding: 12px 16px;
            margin-bottom: 18px;
            border-radius: 12px;
            font-size: 13.5px;
            font-weight: 500;
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #B91C1C);
            border: 1px solid var(--err-border, #F5B5B5);
        }

        /* Panel head */
        .panel-head-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
            padding-bottom: 14px;
            margin-bottom: 14px;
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

        /* 4 KPI cards */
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
        .kpi-card--gold { border-top-color: var(--sand-500, #B68D65); }
        .kpi-card--info { border-top-color: #2563EB; }
        .kpi-card--ok { border-top-color: #16A34A; }
        .kpi-card--warn { border-top-color: #D97706; }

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
        .kpi-icon--gold { background: var(--sand-100, #F4EDE4); color: var(--sand-600, #8F6844); }
        .kpi-icon--info { background: var(--info-bg, #E8F1FD); color: var(--info-text, #1D4ED8); }
        .kpi-icon--ok { background: var(--ok-bg, #E6F6EC); color: var(--ok-text, #166534); }
        .kpi-icon--warn { background: var(--warn-bg, #FEF5DC); color: var(--warn-text, #92400E); }

        .kpi-num {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: clamp(22px, 1.8vw, 28px);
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

        /* Biểu đồ cột doanh thu theo ngày (thuần CSS + JS nội bộ) */
        .rev-chart-box {
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 12px;
            padding: 16px 18px 12px;
            margin-bottom: 18px;
            overflow-x: auto;
        }
        .rev-chart-top {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            margin-bottom: 14px;
            font-size: 12.5px;
            color: var(--text-muted, #76695E);
        }
        .rev-split-wrap {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .rev-legend {
            display: inline-flex;
            align-items: center;
            gap: 12px;
            font-size: 12px;
            font-weight: 600;
            color: var(--espresso-800, #2E2219);
        }
        .rev-legend span {
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        .dot-room { width: 8px; height: 8px; border-radius: 50%; background: #2563EB; display: inline-block; }
        .dot-svc { width: 8px; height: 8px; border-radius: 50%; background: #16A34A; display: inline-block; }
        .rev-split-bar {
            display: flex;
            gap: 3px;
            width: 100%;
            height: 7px;
            border-radius: 99px;
            background: var(--sand-200, #EADBCB);
            overflow: hidden;
            margin-bottom: 16px;
        }
        .rev-split-bar .seg-room { background: #3B82F6; height: 100%; border-radius: 99px; }
        .rev-split-bar .seg-svc { background: #22C55E; height: 100%; border-radius: 99px; }

        .rev-chart-bars {
            display: flex;
            align-items: flex-end;
            gap: 8px;
            height: 150px;
            padding-top: 26px;
            border-bottom: 1.5px solid var(--sand-200, #EADBCB);
            min-width: min-content;
        }
        .rev-bar-col {
            flex: 1 0 30px;
            max-width: 56px;
            height: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-end;
            position: relative;
        }
        .rev-bar-fill {
            width: 100%;
            max-width: 34px;
            min-height: 2px;
            border-radius: 6px 6px 0 0;
            background: linear-gradient(180deg, var(--sand-500, #B68D65) 0%, var(--sand-600, #8F6844) 100%);
            transition: height 0.35s ease, background 0.2s ease;
            cursor: default;
        }
        .rev-bar-col:hover .rev-bar-fill {
            background: linear-gradient(180deg, var(--espresso-700, #4A3525) 0%, var(--espresso-900, #1F1712) 100%);
        }
        .rev-bar-tip {
            position: absolute;
            bottom: calc(100% - 20px);
            left: 50%;
            transform: translateX(-50%) translateY(4px);
            background: var(--espresso-900, #1F1712);
            color: #FFFFFF;
            font-size: 11px;
            font-weight: 600;
            padding: 4px 8px;
            border-radius: 6px;
            white-space: nowrap;
            pointer-events: none;
            opacity: 0;
            transition: opacity 0.16s ease, transform 0.16s ease;
            z-index: 10;
            box-shadow: 0 4px 12px rgba(22, 16, 12, 0.25);
        }
        .rev-bar-col:hover .rev-bar-tip {
            opacity: 1;
            transform: translateX(-50%) translateY(0);
        }
        .rev-chart-labels {
            display: flex;
            gap: 8px;
            padding-top: 6px;
            min-width: min-content;
        }
        .rev-bar-lbl {
            flex: 1 0 30px;
            max-width: 56px;
            text-align: center;
            font-size: 11px;
            color: var(--text-muted, #76695E);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        /* Bảng báo cáo */
        .table-responsive {
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
        }
        .num-col,
        .panel th.num-col {
            text-align: right;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .panel td.date-col {
            white-space: nowrap;
            font-weight: 600;
            color: var(--espresso-900, #1F1712);
        }
        .panel td.discount-col {
            color: #B45309;
        }
        .panel td.rev-col {
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .total-row td {
            font-weight: 800;
            background: var(--sand-50, #FAF7F2);
            border-top: 2px solid var(--sand-300, #DCC1AA);
            color: var(--espresso-900, #1F1712);
        }
        .panel tbody tr.total-row:hover {
            background: var(--sand-100, #F4EDE4);
        }

        /* Lưới 2 panel cuối: Lượng khách + Hiệu suất */
        .two-col-panels {
            display: grid;
            grid-template-columns: minmax(280px, 1fr) minmax(380px, 1.6fr);
            gap: 20px;
            margin-bottom: 20px;
        }
        .two-col-panels .panel {
            margin-bottom: 0;
        }
        .guest-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 12px;
        }
        .occ-grid {
            display: grid;
            grid-template-columns: repeat(5, minmax(0, 1fr));
            gap: 9px;
        }
        .metric-tile {
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            padding: 14px 12px;
            transition: var(--transition, all 0.22s ease);
        }
        .metric-tile:hover {
            background: #FFFFFF;
            border-color: var(--sand-400, #C9A58E);
        }
        .metric-tile--ok {
            background: #F3FBF6;
            border-color: #C7EBD3;
        }
        .metric-tile--info {
            background: #F3F8FE;
            border-color: #C5DCFA;
        }
        .metric-tile .num {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: clamp(20px, 1.6vw, 25px);
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            font-variant-numeric: tabular-nums;
            line-height: 1.15;
        }
        .metric-tile .label {
            font-size: 12px;
            font-weight: 500;
            color: var(--text-muted, #76695E);
            margin-top: 5px;
            line-height: 1.3;
        }

        .occ-progress {
            width: 100%;
            height: 8px;
            border-radius: 99px;
            background: var(--sand-100, #F4EDE4);
            overflow: hidden;
            margin-bottom: 14px;
        }
        .occ-progress-fill {
            height: 100%;
            border-radius: 99px;
            background: linear-gradient(90deg, #16A34A 0%, #22C55E 100%);
            transition: width 0.4s ease;
        }

        .formula-note {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 12.5px;
            color: var(--text-muted, #76695E);
            margin-bottom: 14px;
        }

        /* Responsive */
        @media (max-width: 1220px) {
            .two-col-panels {
                grid-template-columns: 1fr;
            }
        }
        @media (max-width: 1120px) {
            .stats-kpi {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }
        @media (max-width: 720px) {
            .occ-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }
        @media (max-width: 560px) {
            .stats-kpi,
            .guest-grid {
                grid-template-columns: 1fr;
            }
        }

        /* In báo cáo gọn đẹp */
        @media print {
            .sidebar,
            .topbar,
            .filter-panel,
            .no-print {
                display: none !important;
            }
            .main {
                margin-left: 0 !important;
                background: #FFFFFF !important;
            }
            .content {
                padding: 0 !important;
                max-width: 100% !important;
            }
            .panel,
            .kpi-card {
                box-shadow: none !important;
                border: 1px solid #DDD !important;
                break-inside: avoid;
            }
            .stats-kpi {
                grid-template-columns: repeat(4, minmax(0, 1fr)) !important;
            }
            .rev-bar-tip {
                display: none !important;
            }
            body {
                background: #FFFFFF !important;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Báo cáo thống kê</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; Quản lý</span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">
            <c:if test="${not empty loi}">
                <div class="alert-box--error"><c:out value="${loi}"/></div>
            </c:if>

            <div class="panel dash-hero">
                <div class="toolbar">
                    <div>
                        <div class="pretitle">Phân tích &amp; tài chính</div>
                        <h3>Báo cáo doanh thu &amp; công suất phòng</h3>
                        <c:if test="${not empty tuNgay and not empty denNgay}">
                            <span class="range-badge">
                                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                                <span><c:out value="${tuNgay}"/> &rarr; <c:out value="${denNgay}"/></span>
                            </span>
                        </c:if>
                    </div>
                    <div class="dash-hero-actions no-print">
                        <c:if test="${coKetQua and empty loi}">
                            <button type="button" class="btn-outline-ynwa" onclick="window.print()">
                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="6 9 6 2 18 2 18 9"/><path d="M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2"/><rect x="6" y="14" width="12" height="8"/></svg>
                                In báo cáo
                            </button>
                        </c:if>
                        <a href="<%= prefix %>/dashboard" class="btn-outline-ynwa">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="15 18 9 12 15 6"/></svg>
                            Dashboard
                        </a>
                    </div>
                </div>
            </div>

            <div class="panel filter-panel">
                <form action="<%= prefix %>/baocao" method="get" class="filter-form">
                    <div class="form-field">
                        <label for="tuNgay">Từ ngày</label>
                        <input type="date" id="tuNgay" name="tuNgay" value="<c:out value='${tuNgay}'/>">
                    </div>
                    <div class="form-field">
                        <label for="denNgay">Đến ngày</label>
                        <input type="date" id="denNgay" name="denNgay" value="<c:out value='${denNgay}'/>">
                    </div>
                    <div class="filter-actions">
                        <button type="submit" class="btn-primary-ynwa">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                            Xem báo cáo
                        </button>
                        <a href="<%= prefix %>/baocao" class="btn-outline-ynwa">Tháng này</a>
                    </div>
                </form>
            </div>

            <c:if test="${coKetQua and empty loi}">
                <c:set var="coDuLieuDoanhThu" value="${not empty doanhThuNgay and tongDoanhThu != null}"/>
                <c:set var="kpiDt" value="${coDuLieuDoanhThu ? tongDoanhThu.doanhThu : 0}"/>
                <c:set var="kpiSoHd" value="${coDuLieuDoanhThu ? tongDoanhThu.soHoaDon : 0}"/>
                <c:set var="kpiTp" value="${coDuLieuDoanhThu ? tongDoanhThu.tienPhong : 0}"/>
                <c:set var="kpiTdv" value="${coDuLieuDoanhThu ? tongDoanhThu.tienDichVu : 0}"/>
                <c:set var="kpiGg" value="${coDuLieuDoanhThu ? tongDoanhThu.giamGia : 0}"/>
                <c:set var="tyLeBar" value="${empty hieuSuat.tyLe ? 0 : hieuSuat.tyLe}"/>

                <fmt:formatNumber value="${kpiDt}" pattern="#,##0" var="kpiDtStr"/>
                <fmt:formatNumber value="${kpiTp}" pattern="#,##0" var="kpiTpStr"/>
                <fmt:formatNumber value="${kpiTdv}" pattern="#,##0" var="kpiTdvStr"/>
                <fmt:formatNumber value="${kpiGg}" pattern="#,##0" var="kpiGgStr"/>
                <fmt:formatNumber value="${hieuSuat.tyLe}" pattern="0.0" var="tyLeStr"/>

                <div class="stats-kpi">
                    <div class="kpi-card kpi-card--gold">
                        <div class="kpi-head">
                            <div class="kpi-label">Tổng doanh thu</div>
                            <span class="kpi-icon kpi-icon--gold" aria-hidden="true">
                                <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
                            </span>
                        </div>
                        <div class="kpi-num"><c:out value="${kpiDtStr}"/> đ</div>
                        <div class="kpi-sub"><c:out value="${kpiSoHd}"/> hóa đơn đã thanh toán</div>
                    </div>

                    <div class="kpi-card kpi-card--info">
                        <div class="kpi-head">
                            <div class="kpi-label">Tiền phòng</div>
                            <span class="kpi-icon kpi-icon--info" aria-hidden="true">
                                <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M2 18v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5"/><path d="M4 11V7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v4"/><path d="M2 16h20"/></svg>
                            </span>
                        </div>
                        <div class="kpi-num"><c:out value="${kpiTpStr}"/> đ</div>
                        <div class="kpi-sub">Dịch vụ: <c:out value="${kpiTdvStr}"/> đ &middot; Giảm: <c:out value="${kpiGgStr}"/> đ</div>
                    </div>

                    <div class="kpi-card kpi-card--ok">
                        <div class="kpi-head">
                            <div class="kpi-label">Tỷ lệ lấp đầy</div>
                            <span class="kpi-icon kpi-icon--ok" aria-hidden="true">
                                <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>
                            </span>
                        </div>
                        <div class="kpi-num"><c:out value="${tyLeStr}"/>%</div>
                        <div class="kpi-sub"><c:out value="${hieuSuat.soDemCoKhach}"/> / <c:out value="${hieuSuat.tongDemCoThe}"/> đêm có thể bán</div>
                    </div>

                    <div class="kpi-card kpi-card--warn">
                        <div class="kpi-head">
                            <div class="kpi-label">Khách khác nhau</div>
                            <span class="kpi-icon kpi-icon--warn" aria-hidden="true">
                                <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                            </span>
                        </div>
                        <div class="kpi-num"><c:out value="${khach.soKhach}"/></div>
                        <div class="kpi-sub"><c:out value="${khach.soDon}"/> đơn đã nhận phòng</div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head-row">
                        <div class="head-title-wrap">
                            <span class="head-icon" aria-hidden="true">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
                            </span>
                            <div>
                                <div class="pretitle" style="margin-bottom: 2px;">Chi tiết theo thời gian</div>
                                <h3>Doanh thu theo ngày</h3>
                            </div>
                        </div>
                        <span class="count-chip"><c:out value="${kpiSoHd}"/> hóa đơn</span>
                    </div>

                    <div class="formula-note">
                        Doanh thu = tiền phòng + tiền dịch vụ - giảm giá (không trừ tiền cọc).
                    </div>

                    <c:if test="${coDuLieuDoanhThu}">
                        <div class="rev-chart-box">
                            <div class="rev-chart-top">
                                <div class="rev-split-wrap">
                                    <strong>Cơ cấu doanh thu:</strong>
                                    <div class="rev-legend">
                                        <span><i class="dot-room"></i> Tiền phòng (<c:out value="${kpiTpStr}"/> đ)</span>
                                        <span><i class="dot-svc"></i> Tiền dịch vụ (<c:out value="${kpiTdvStr}"/> đ)</span>
                                    </div>
                                </div>
                                <span>Rê chuột vào cột để xem chi tiết ngày</span>
                            </div>
                            <div class="rev-split-bar">
                                <c:if test="${kpiTp > 0}">
                                    <span class="seg-room" style="flex: ${kpiTp} 1 0%;"></span>
                                </c:if>
                                <c:if test="${kpiTdv > 0}">
                                    <span class="seg-svc" style="flex: ${kpiTdv} 1 0%;"></span>
                                </c:if>
                            </div>
                            <div class="rev-chart-bars" id="revChartBars">
                                <c:forEach var="dong" items="${doanhThuNgay}">
                                    <fmt:formatNumber value="${dong.doanhThu}" pattern="#,##0" var="barDtStr"/>
                                    <div class="rev-bar-col" data-val="<c:out value='${dong.doanhThu}'/>" data-date="<c:out value='${dong.nhan}'/>">
                                        <span class="rev-bar-tip"><c:out value="${dong.nhan}"/>: <c:out value="${barDtStr}"/> đ</span>
                                        <div class="rev-bar-fill" style="height: 2px;"></div>
                                    </div>
                                </c:forEach>
                            </div>
                            <div class="rev-chart-labels" id="revChartLabels">
                                <c:forEach var="dong" items="${doanhThuNgay}">
                                    <div class="rev-bar-lbl" data-date="<c:out value='${dong.nhan}'/>"><c:out value="${dong.nhan}"/></div>
                                </c:forEach>
                            </div>
                        </div>
                    </c:if>

                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>Ngày</th>
                                    <th class="num-col">Số hóa đơn</th>
                                    <th class="num-col">Tiền phòng</th>
                                    <th class="num-col">Tiền dịch vụ</th>
                                    <th class="num-col">Giảm giá</th>
                                    <th class="num-col">Doanh thu</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty doanhThuNgay}">
                                        <tr>
                                            <td colspan="6" class="empty">Không có hóa đơn đã thanh toán trong khoảng này</td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="dong" items="${doanhThuNgay}">
                                            <tr>
                                                <td class="date-col"><c:out value="${dong.nhan}"/></td>
                                                <td class="num-col"><c:out value="${dong.soHoaDon}"/></td>
                                                <td class="num-col">
                                                    <fmt:formatNumber value="${dong.tienPhong}" pattern="#,##0" var="tpStr"/>
                                                    <c:out value="${tpStr}"/> đ
                                                </td>
                                                <td class="num-col">
                                                    <fmt:formatNumber value="${dong.tienDichVu}" pattern="#,##0" var="tdvStr"/>
                                                    <c:out value="${tdvStr}"/> đ
                                                </td>
                                                <td class="num-col discount-col">
                                                    <fmt:formatNumber value="${dong.giamGia}" pattern="#,##0" var="ggStr"/>
                                                    <c:out value="${ggStr}"/> đ
                                                </td>
                                                <td class="num-col rev-col">
                                                    <fmt:formatNumber value="${dong.doanhThu}" pattern="#,##0" var="dtStr"/>
                                                    <c:out value="${dtStr}"/> đ
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <tr class="total-row">
                                            <td>Tổng cộng</td>
                                            <td class="num-col"><c:out value="${tongDoanhThu.soHoaDon}"/></td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${tongDoanhThu.tienPhong}" pattern="#,##0" var="tongTpStr"/>
                                                <c:out value="${tongTpStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${tongDoanhThu.tienDichVu}" pattern="#,##0" var="tongTdvStr"/>
                                                <c:out value="${tongTdvStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${tongDoanhThu.giamGia}" pattern="#,##0" var="tongGgStr"/>
                                                <c:out value="${tongGgStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${tongDoanhThu.doanhThu}" pattern="#,##0" var="tongDtStr"/>
                                                <c:out value="${tongDtStr}"/> đ
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <c:if test="${tuNgay ne denNgay}">
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                                </span>
                                <div>
                                    <div class="pretitle" style="margin-bottom: 2px;">Tổng hợp theo kỳ</div>
                                    <h3>Doanh thu theo tháng</h3>
                                </div>
                            </div>
                            <span class="count-chip"><c:out value="${kpiSoHd}"/> hóa đơn</span>
                        </div>
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Tháng</th>
                                        <th class="num-col">Số hóa đơn</th>
                                        <th class="num-col">Tiền phòng</th>
                                        <th class="num-col">Tiền dịch vụ</th>
                                        <th class="num-col">Giảm giá</th>
                                        <th class="num-col">Doanh thu</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty doanhThuThang}">
                                            <tr>
                                                <td colspan="6" class="empty">Không có hóa đơn đã thanh toán trong khoảng này</td>
                                            </tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="dong" items="${doanhThuThang}">
                                                <tr>
                                                    <td class="date-col"><c:out value="${dong.nhan}"/></td>
                                                    <td class="num-col"><c:out value="${dong.soHoaDon}"/></td>
                                                    <td class="num-col">
                                                        <fmt:formatNumber value="${dong.tienPhong}" pattern="#,##0" var="tpStr"/>
                                                        <c:out value="${tpStr}"/> đ
                                                    </td>
                                                    <td class="num-col">
                                                        <fmt:formatNumber value="${dong.tienDichVu}" pattern="#,##0" var="tdvStr"/>
                                                        <c:out value="${tdvStr}"/> đ
                                                    </td>
                                                    <td class="num-col discount-col">
                                                        <fmt:formatNumber value="${dong.giamGia}" pattern="#,##0" var="ggStr"/>
                                                        <c:out value="${ggStr}"/> đ
                                                    </td>
                                                    <td class="num-col rev-col">
                                                        <fmt:formatNumber value="${dong.doanhThu}" pattern="#,##0" var="dtStr"/>
                                                        <c:out value="${dtStr}"/> đ
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                            <tr class="total-row">
                                                <td>Tổng cộng</td>
                                                <td class="num-col"><c:out value="${tongDoanhThu.soHoaDon}"/></td>
                                                <td class="num-col">
                                                    <fmt:formatNumber value="${tongDoanhThu.tienPhong}" pattern="#,##0" var="tongTpStr"/>
                                                    <c:out value="${tongTpStr}"/> đ
                                                </td>
                                                <td class="num-col">
                                                    <fmt:formatNumber value="${tongDoanhThu.tienDichVu}" pattern="#,##0" var="tongTdvStr"/>
                                                    <c:out value="${tongTdvStr}"/> đ
                                                </td>
                                                <td class="num-col">
                                                    <fmt:formatNumber value="${tongDoanhThu.giamGia}" pattern="#,##0" var="tongGgStr"/>
                                                    <c:out value="${tongGgStr}"/> đ
                                                </td>
                                                <td class="num-col">
                                                    <fmt:formatNumber value="${tongDoanhThu.doanhThu}" pattern="#,##0" var="tongDtStr"/>
                                                    <c:out value="${tongDtStr}"/> đ
                                                </td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </c:if>

                <div class="two-col-panels">
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                                </span>
                                <h3>Lượng khách</h3>
                            </div>
                        </div>
                        <div class="guest-grid">
                            <div class="metric-tile metric-tile--info">
                                <div class="num"><c:out value="${khach.soDon}"/></div>
                                <div class="label">Số đơn đã nhận phòng</div>
                            </div>
                            <div class="metric-tile metric-tile--ok">
                                <div class="num"><c:out value="${khach.soKhach}"/></div>
                                <div class="label">Số khách khác nhau</div>
                            </div>
                        </div>
                    </div>

                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>
                                </span>
                                <h3>Hiệu suất phòng</h3>
                            </div>
                            <span class="count-chip"><c:out value="${tyLeStr}"/>% lấp đầy</span>
                        </div>
                        <div class="formula-note">
                            Công thức: số đêm có khách / (số phòng qua đêm &times; số ngày)
                        </div>
                        <div class="occ-progress" aria-label="Tỷ lệ lấp đầy">
                            <div class="occ-progress-fill" style="width: clamp(0%, ${tyLeBar}%, 100%);"></div>
                        </div>
                        <div class="occ-grid">
                            <div class="metric-tile metric-tile--ok">
                                <div class="num"><c:out value="${tyLeStr}"/>%</div>
                                <div class="label">Tỷ lệ lấp đầy</div>
                            </div>
                            <div class="metric-tile metric-tile--info">
                                <div class="num"><c:out value="${hieuSuat.soDemCoKhach}"/></div>
                                <div class="label">Số đêm có khách</div>
                            </div>
                            <div class="metric-tile">
                                <div class="num"><c:out value="${hieuSuat.soPhong}"/></div>
                                <div class="label">Số phòng qua đêm</div>
                            </div>
                            <div class="metric-tile">
                                <div class="num"><c:out value="${hieuSuat.soNgay}"/></div>
                                <div class="label">Số ngày</div>
                            </div>
                            <div class="metric-tile">
                                <div class="num"><c:out value="${hieuSuat.tongDemCoThe}"/></div>
                                <div class="label">Tổng đêm có thể bán</div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </div>

</div>

<script>
    (function () {
        var cols = document.querySelectorAll('#revChartBars .rev-bar-col');
        if (!cols.length) return;

        var values = [];
        var maxVal = 0;
        for (var i = 0; i < cols.length; i++) {
            var v = parseFloat(cols[i].getAttribute('data-val'));
            if (isNaN(v) || v < 0) v = 0;
            values.push(v);
            if (v > maxVal) maxVal = v;
        }

        for (var j = 0; j < cols.length; j++) {
            var fill = cols[j].querySelector('.rev-bar-fill');
            if (!fill) continue;
            if (maxVal <= 0 || values[j] <= 0) {
                fill.style.height = '2px';
                fill.style.opacity = '0.35';
            } else {
                var pct = Math.max(5, Math.round((values[j] / maxVal) * 100));
                fill.style.height = pct + '%';
            }
        }

        var labels = document.querySelectorAll('#revChartLabels .rev-bar-lbl');
        for (var k = 0; k < labels.length; k++) {
            var raw = (labels[k].getAttribute('data-date') || '').trim();
            if (/^\d{4}-\d{2}-\d{2}$/.test(raw)) {
                labels[k].textContent = raw.slice(8, 10) + '/' + raw.slice(5, 7);
            } else if (/^\d{2}\/\d{2}\/\d{4}$/.test(raw)) {
                labels[k].textContent = raw.slice(0, 5);
            }
        }
    })();
</script>
</body>
</html>
