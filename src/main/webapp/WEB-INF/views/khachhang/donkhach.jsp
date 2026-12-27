<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null)
            ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "K";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Đơn đặt phòng của tôi - YOU'LL NEVER WALK ALONE HOTEL</title>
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
        a.btn-primary-ynwa:link,
        a.btn-primary-ynwa:visited,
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
            transform: none;
            box-shadow: none;
        }

        .btn-danger-ynwa,
        a.btn-danger-ynwa,
        button.btn-danger-ynwa {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 38px;
            padding: 0 15px;
            margin-left: 0;
            border-radius: 10px;
            border: 1.5px solid #F2B8B5;
            background: #FFF6F6;
            color: #B42318;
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
        .btn-danger-ynwa:hover,
        a.btn-danger-ynwa:hover,
        button.btn-danger-ynwa:hover {
            background: #FEE4E2;
            border-color: #E28681;
            color: #912018;
            text-decoration: none;
            transform: none;
            box-shadow: none;
        }

        .btn-row,
        a.btn-row,
        a.btn-row:link,
        a.btn-row:visited,
        button.btn-row {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            font-size: 12.5px;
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
        .alert-box--ok {
            padding: 12px 16px;
            margin-bottom: 18px;
            border-radius: 12px;
            font-size: 13.5px;
            font-weight: 600;
            background: var(--ok-bg, #E6F6EC);
            color: var(--ok-text, #166534);
            border: 1px solid #B6E7C8;
        }
        .inline-form-error {
            padding: 10px 14px;
            margin-bottom: 14px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #B91C1C);
            border: 1px solid var(--err-border, #F5B5B5);
        }

        /* Hero đồng bộ dichvu.jsp & datphong.jsp */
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

        /* KPI cards */
        .kpi-strip {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(175px, 1fr));
            gap: 14px;
            margin-bottom: 20px;
        }
        .kpi-card {
            background: #FFFFFF;
            border: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
            border-top: 3px solid var(--sand-500, #B68D65);
            border-radius: var(--radius-lg, 14px);
            padding: 16px 20px;
            box-shadow: var(--shadow-sm, 0 2px 10px rgba(22, 16, 12, 0.04));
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
            color: var(--text-muted, #76695E);
        }
        .kpi-num {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 26px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            line-height: 1.15;
            font-variant-numeric: tabular-nums;
        }

        /* Panel lọc chip */
        .filter-panel {
            padding: 14px 22px;
        }
        .filter-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }
        button.filter-chip {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 34px;
            padding: 0 14px;
            margin-left: 0;
            border-radius: 999px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: var(--sand-50, #FAF7F2);
            color: var(--espresso-800, #2E2219);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 12.5px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            cursor: pointer;
            white-space: nowrap;
            transition: var(--transition, all 0.22s ease);
        }
        button.filter-chip:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            transform: none;
            box-shadow: none;
        }
        button.filter-chip.active {
            background: var(--espresso-800, #2E2219);
            border-color: var(--espresso-800, #2E2219);
            color: #FFFFFF;
        }

        /* Header panel danh sách */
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

        /* Bảng dữ liệu */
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
        .panel th.actions-col {
            text-align: right;
        }
        .booking-row.is-hidden {
            display: none;
        }
        .room-code {
            display: inline-flex;
            align-items: center;
            padding: 4px 10px;
            border-radius: 8px;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 13px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            white-space: nowrap;
        }
        .price-val {
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .date-cell {
            white-space: nowrap;
            color: var(--text-body, #3A3028);
            font-variant-numeric: tabular-nums;
        }

        /* Badge trạng thái đồng màu datphong.jsp & dichvu.jsp */
        .badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 11px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }
        .badge-wait { background: var(--warn-bg, #FEF5DC); color: var(--warn-text, #92400E); }
        .badge-ok { background: var(--ok-bg, #E6F6EC); color: var(--ok-text, #166534); }
        .badge-in { background: var(--info-bg, #E8F1FD); color: var(--info-text, #1D4ED8); }
        .badge-out { background: var(--muted-bg, #EFECE8); color: var(--muted-text, #574F49); }
        .badge-cancel { background: var(--err-bg, #FCEAEA); color: var(--err-text, #B91C1C); }
        .badge-other { background: var(--sand-100, #F4EDE4); color: var(--espresso-800, #2E2219); }
        .badge-wait::before,
        .badge-ok::before,
        .badge-in::before,
        .badge-out::before,
        .badge-cancel::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
            display: inline-block;
            flex-shrink: 0;
        }

        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
            flex-wrap: nowrap;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 48px 24px;
            color: var(--text-muted, #76695E);
        }
        .empty-icon {
            width: 56px;
            height: 56px;
            margin: 0 auto 14px;
            border-radius: 14px;
            background: var(--sand-100, #F4EDE4);
            color: var(--sand-600, #8F6844);
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .empty-state h4 {
            margin: 0 0 6px;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 16.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .empty-state p {
            margin: 0 0 18px;
            font-size: 13.5px;
        }

        /* Làm mờ toàn bộ trang phía sau khi mở modal */
        .app {
            transition: filter 0.22s ease;
        }
        body.modal-open {
            overflow: hidden;
        }
        body.modal-open .app {
            filter: blur(4px);
            pointer-events: none;
            user-select: none;
        }

        /* Modal đặt phòng */
        .booking-modal-backdrop {
            position: fixed;
            inset: 0;
            display: none;
            align-items: center;
            justify-content: center;
            padding: 20px;
            background: rgba(22, 16, 12, 0.46);
            backdrop-filter: blur(6px);
            -webkit-backdrop-filter: blur(6px);
            z-index: 9999;
        }
        .booking-modal-backdrop.is-open {
            display: flex;
        }
        .booking-modal-card {
            width: 100%;
            max-width: 560px;
            max-height: calc(100vh - 40px);
            overflow-y: auto;
            background: linear-gradient(180deg, #FFFFFF 0%, #FCF9F4 100%);
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-top: 4px solid var(--sand-500, #B68D65);
            border-radius: 18px;
            padding: 24px 26px;
            box-shadow: 0 28px 70px rgba(22, 16, 12, 0.34);
            animation: ynwaModalIn 0.2s cubic-bezier(0.22, 1, 0.36, 1);
        }
        @keyframes ynwaModalIn {
            from { opacity: 0; transform: translateY(12px) scale(0.98); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
        .booking-modal-head {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 12px;
            padding-bottom: 16px;
            margin-bottom: 18px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
        }
        .modal-title-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .modal-pretitle {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            color: var(--sand-600, #8F6844);
            margin-bottom: 2px;
        }
        .booking-modal-head h3 {
            margin: 0;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 18.5px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            line-height: 1.2;
        }
        button.booking-modal-close {
            width: 34px;
            height: 34px;
            padding: 0;
            margin: 0;
            border-radius: 9px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: #FFFFFF;
            color: var(--espresso-800, #2E2219);
            font-size: 18px;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            transition: var(--transition, all 0.22s ease);
        }
        button.booking-modal-close:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            transform: none;
            box-shadow: none;
        }
        .modal-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 14px;
        }
        .modal-field label {
            font-size: 12.5px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }
        .modal-field select,
        .modal-field input[type="date"] {
            width: 100%;
            height: 42px;
            padding: 0 13px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            background: #FFFFFF;
            color: var(--text-dark, #1E1712);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            outline: none;
            box-sizing: border-box;
            transition: var(--transition, all 0.22s ease);
        }
        .modal-field select:focus,
        .modal-field input[type="date"]:focus {
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }
        .modal-field select.is-invalid,
        .modal-field input[type="date"].is-invalid {
            border-color: #DC2626;
            background: #FFF9F9;
            box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.14);
        }
        .modal-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }
        .estimate-card {
            margin: 4px 0 2px;
            padding: 14px 16px;
            border-radius: 12px;
            background: var(--sand-50, #FAF7F2);
            border: 1px dashed var(--sand-300, #DCC1AA);
            display: flex;
            flex-direction: column;
            gap: 8px;
        }
        .estimate-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            font-size: 13px;
            color: var(--text-body, #3A3028);
            font-variant-numeric: tabular-nums;
        }
        .estimate-row strong {
            color: var(--espresso-900, #1F1712);
        }
        .estimate-total {
            padding-top: 8px;
            border-top: 1px solid var(--sand-200, #EADBCB);
            font-size: 14px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .estimate-total strong {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 16px;
            color: var(--sand-600, #8F6844);
        }
        .modal-note {
            margin: 12px 0 0;
            font-size: 12px;
            color: var(--text-muted, #76695E);
            line-height: 1.45;
        }
        .booking-modal-actions {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 18px;
            padding-top: 16px;
            border-top: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
        }

        @media (max-width: 580px) {
            .modal-grid-2 {
                grid-template-columns: 1fr;
                gap: 0;
            }
            .booking-modal-card {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
<c:set var="moModalTuDong" value="${param.action == 'dat' or not empty loaiChon or not empty ngayDenNhap or not empty ngayDiNhap}" />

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

            <c:if test="${not empty loi and not moModalTuDong}">
                <div class="alert-box--error"><c:out value="${loi}"/></div>
            </c:if>

            <c:if test="${param.dat == 'ok'}">
                <div class="alert-box--ok">Đã gửi yêu cầu, vui lòng chờ lễ tân xác nhận.</div>
            </c:if>

            <!-- HERO -->
            <div class="panel dash-hero">
                <div class="toolbar">
                    <div>
                        <div class="pretitle">Lưu trú &amp; đặt phòng</div>
                        <h3>Lịch sử &amp; yêu cầu đặt phòng</h3>
                    </div>
                    <div class="dash-hero-actions">
                        <button type="button" class="btn-primary-ynwa" onclick="moModalDatPhong()">+ Đặt phòng mới</button>
                    </div>
                </div>
            </div>

            <!-- ĐẾM THỐNG KÊ -->
            <c:set var="cntTong" value="0" />
            <c:set var="cntCho" value="0" />
            <c:set var="cntXong" value="0" />
            <c:set var="cntHuy" value="0" />
            <c:forEach var="item" items="${dsDatPhong}">
                <c:set var="cntTong" value="${cntTong + 1}" />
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

            <!-- BỘ LỌC TRẠNG THÁI -->
            <div class="panel filter-panel">
                <div class="filter-bar">
                    <button type="button" class="filter-chip active" onclick="locDon('ALL', this)">Tất cả</button>
                    <button type="button" class="filter-chip" onclick="locDon('CHO_XAC_NHAN', this)">Chờ xác nhận</button>
                    <button type="button" class="filter-chip" onclick="locDon('DA_XAC_NHAN', this)">Đã xác nhận</button>
                    <button type="button" class="filter-chip" onclick="locDon('DA_NHAN_PHONG', this)">Đang ở</button>
                    <button type="button" class="filter-chip" onclick="locDon('DA_TRA_PHONG', this)">Đã trả phòng</button>
                    <button type="button" class="filter-chip" onclick="locDon('HUY', this)">Đã hủy</button>
                </div>
            </div>

            <!-- DANH SÁCH ĐƠN -->
            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <span class="head-icon" aria-hidden="true">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                        </span>
                        <h3>Danh sách đơn đặt phòng</h3>
                    </div>
                    <span class="count-chip" id="soDonHienThi">${cntTong} đơn</span>
                </div>

                <c:choose>
                    <c:when test="${empty dsDatPhong}">
                        <div class="empty-state">
                            <div class="empty-icon" aria-hidden="true">
                                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/>
                                </svg>
                            </div>
                            <h4>Chưa có đơn đặt phòng nào</h4>
                            <p>Hãy chọn loại phòng và ngày lưu trú để gửi yêu cầu đặt phòng ngay.</p>
                            <button type="button" class="btn-primary-ynwa" onclick="moModalDatPhong()">+ Đặt phòng mới</button>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Mã</th>
                                        <th>Phòng</th>
                                        <th>Ngày đến</th>
                                        <th>Ngày đi</th>
                                        <th class="num-col">Tiền cọc</th>
                                        <th>Trạng thái</th>
                                        <th class="actions-col">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody id="bookingTableBody">
                                    <c:forEach var="b" items="${dsDatPhong}">
                                        <c:set var="lopTrangThai" value="badge-other"/>
                                        <c:choose>
                                            <c:when test="${b.trangThai == 'CHO_XAC_NHAN'}"><c:set var="lopTrangThai" value="badge-wait"/></c:when>
                                            <c:when test="${b.trangThai == 'DA_XAC_NHAN'}"><c:set var="lopTrangThai" value="badge-ok"/></c:when>
                                            <c:when test="${b.trangThai == 'DA_NHAN_PHONG' or b.trangThai == 'DANG_O'}"><c:set var="lopTrangThai" value="badge-in"/></c:when>
                                            <c:when test="${b.trangThai == 'DA_TRA_PHONG'}"><c:set var="lopTrangThai" value="badge-out"/></c:when>
                                            <c:when test="${b.trangThai == 'HUY' or b.trangThai == 'DA_HUY'}"><c:set var="lopTrangThai" value="badge-cancel"/></c:when>
                                        </c:choose>
                                        <tr class="booking-row" data-status="<c:out value='${b.trangThai}'/>">
                                            <td><strong>#${b.id}</strong></td>
                                            <td><span class="room-code"><c:out value="${b.soPhong}"/></span></td>
                                            <td class="date-cell"><c:out value="${b.ngayDenHienThi}"/></td>
                                            <td class="date-cell"><c:out value="${b.ngayDiHienThi}"/></td>
                                            <td class="num-col price-val">
                                                <c:choose>
                                                    <c:when test="${b.tienCoc != null}"><fmt:formatNumber value="${b.tienCoc}" pattern="#,##0"/> đ</c:when>
                                                    <c:otherwise>0 đ</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td><span class="badge ${lopTrangThai}"><c:out value="${b.trangThaiHienThi}"/></span></td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <c:if test="${b.trangThai == 'CHO_XAC_NHAN'}">
                                                        <form action="${base}" method="post" style="display:inline;"
                                                              onsubmit="return confirm('Hủy đơn này?')">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="huy">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="submit" class="btn-danger-ynwa btn-row">Hủy đơn</button>
                                                        </form>
                                                    </c:if>
                                                    <c:if test="${b.trangThai == 'DA_TRA_PHONG'}">
                                                        <a href="${pageContext.request.contextPath}/khach/hoadon?datPhongId=${b.id}"
                                                           class="btn-outline-ynwa btn-row">Xem hóa đơn</a>
                                                    </c:if>
                                                    <c:if test="${b.trangThai != 'CHO_XAC_NHAN' and b.trangThai != 'DA_TRA_PHONG'}">
                                                        <span style="font-size: 12px; color: var(--text-muted, #76695E);">&mdash;</span>
                                                    </c:if>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <tr id="noFilterMatchRow" style="display: none;">
                                        <td colspan="7" class="empty">Không có đơn đặt phòng nào thuộc trạng thái này.</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

        </div>
    </div>

</div>

<!-- MODAL ĐẶT PHÒNG (NGOÀI .app ĐỂ NỀN PHÍA SAU MỜ RÕ RÀNG) -->
<div id="modalDatPhong" class="booking-modal-backdrop"
     onclick="if (event.target === this) dongModalDatPhong();">
    <div class="booking-modal-card" role="dialog" aria-modal="true" aria-labelledby="modalDatPhongTitle">
        <div class="booking-modal-head">
            <div class="modal-title-group">
                <span class="head-icon" aria-hidden="true">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M2 4v16"/><path d="M2 8h18a2 2 0 0 1 2 2v10"/><path d="M2 17h20"/><path d="M6 8v9"/></svg>
                </span>
                <div>
                    <div class="modal-pretitle">Đặt phòng trực tuyến</div>
                    <h3 id="modalDatPhongTitle">Gửi yêu cầu đặt phòng</h3>
                </div>
            </div>
            <button type="button" class="booking-modal-close" onclick="dongModalDatPhong()" aria-label="Đóng">&times;</button>
        </div>

        <div id="loiModalClient" class="inline-form-error" style="${not empty loi and moModalTuDong ? 'display: block;' : 'display: none;'}">
            <c:if test="${not empty loi and moModalTuDong}"><c:out value="${loi}"/></c:if>
        </div>

        <form id="formDatPhongModal" action="${pageContext.request.contextPath}/khach/datphong" method="post"
              novalidate onsubmit="return kiemTraDatPhongModal()">
            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
            <input type="hidden" name="action" value="dat">

            <div class="modal-field">
                <label for="loaiPhongId">Loại phòng *</label>
                <select id="loaiPhongId" name="loaiPhongId" onchange="capNhatTamTinh()" required>
                    <option value="0" data-gia="0" data-succhua="0">-- Chọn loại phòng --</option>
                    <c:forEach var="loai" items="${dsLoaiPhong}">
                        <option value="${loai.id}"
                                data-gia="<fmt:formatNumber value='${loai.donGia}' pattern='0' groupingUsed='false'/>"
                                data-succhua="<c:out value='${loai.sucChua}'/>"
                                ${loaiChon == loai.id ? 'selected' : ''}>
                            <c:out value="${loai.tenLoai}"/> - <fmt:formatNumber value="${loai.donGia}" pattern="#,##0"/> đ/đêm (tối đa <c:out value="${loai.sucChua}"/> người)
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="modal-grid-2">
                <div class="modal-field">
                    <label for="ngayDen">Ngày đến *</label>
                    <input type="date" id="ngayDen" name="ngayDen" value="<c:out value='${ngayDenNhap}'/>"
                           onchange="dongBoNgayDi(); capNhatTamTinh();" required>
                </div>

                <div class="modal-field">
                    <label for="ngayDi">Ngày đi *</label>
                    <input type="date" id="ngayDi" name="ngayDi" value="<c:out value='${ngayDiNhap}'/>"
                           onchange="capNhatTamTinh();" required>
                </div>
            </div>

            <div id="tomTatDatPhong" class="estimate-card" style="display: none;">
                <div class="estimate-row">
                    <span>Sức chứa tối đa</span>
                    <strong id="ttSucChua">-</strong>
                </div>
                <div class="estimate-row">
                    <span>Đơn giá</span>
                    <strong id="ttDonGia">-</strong>
                </div>
                <div class="estimate-row">
                    <span>Thời gian lưu trú</span>
                    <strong id="ttSoDem">-</strong>
                </div>
                <div class="estimate-row estimate-total">
                    <span>Tạm tính tiền phòng</span>
                    <strong id="ttTamTinh">-</strong>
                </div>
            </div>

            <p class="modal-note">Yêu cầu sẽ ở trạng thái <strong>Chờ xác nhận</strong> cho đến khi lễ tân duyệt và giữ phòng cho bạn.</p>

            <div class="booking-modal-actions">
                <button type="button" class="btn-outline-ynwa" onclick="dongModalDatPhong()">Quay lại</button>
                <button type="submit" class="btn-primary-ynwa">Gửi yêu cầu</button>
            </div>
        </form>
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
                || (status === 'DA_NHAN_PHONG' && (st === 'DA_NHAN_PHONG' || st === 'DANG_O'))
                || (status === 'HUY' && (st === 'HUY' || st === 'DA_HUY'));
            rows[r].classList.toggle('is-hidden', !show);
            if (show) visibleCount++;
        }

        var countChip = document.getElementById('soDonHienThi');
        if (countChip) countChip.textContent = visibleCount + ' đơn';

        var emptyRow = document.getElementById('noFilterMatchRow');
        if (emptyRow) {
            emptyRow.style.display = (rows.length > 0 && visibleCount === 0) ? 'table-row' : 'none';
        }
    }

    function parseIsoDate(s) {
        if (!s || !/^\d{4}-\d{2}-\d{2}$/.test(s)) return null;
        var p = s.split('-');
        return new Date(Number(p[0]), Number(p[1]) - 1, Number(p[2]));
    }

    function formatIsoDate(d) {
        var y = d.getFullYear();
        var m = String(d.getMonth() + 1).padStart(2, '0');
        var day = String(d.getDate()).padStart(2, '0');
        return y + '-' + m + '-' + day;
    }

    function formatVnd(n) {
        return Number(n || 0).toLocaleString('vi-VN') + ' đ';
    }

    function dongBoNgayDi() {
        var oDen = document.getElementById('ngayDen');
        var oDi = document.getElementById('ngayDi');
        if (!oDen || !oDi) return;

        var dDen = parseIsoDate(oDen.value);
        if (!dDen) return;

        var minDi = new Date(dDen.getFullYear(), dDen.getMonth(), dDen.getDate() + 1);
        var minDiStr = formatIsoDate(minDi);
        oDi.min = minDiStr;

        if (oDi.value && oDi.value <= oDen.value) {
            oDi.value = minDiStr;
        }
    }

    function capNhatTamTinh() {
        var sel = document.getElementById('loaiPhongId');
        var box = document.getElementById('tomTatDatPhong');
        if (!sel || !box) return;

        var opt = sel.options[sel.selectedIndex];
        var gia = opt ? Number(opt.getAttribute('data-gia') || 0) : 0;
        var sucChua = opt ? Number(opt.getAttribute('data-succhua') || 0) : 0;
        var dDen = parseIsoDate(document.getElementById('ngayDen').value);
        var dDi = parseIsoDate(document.getElementById('ngayDi').value);

        if (sel.value === '0' || !gia) {
            box.style.display = 'none';
            return;
        }

        document.getElementById('ttSucChua').textContent = sucChua + ' người';
        document.getElementById('ttDonGia').textContent = formatVnd(gia) + '/đêm';

        if (dDen && dDi && dDi > dDen) {
            var soDem = Math.round((dDi - dDen) / 86400000);
            document.getElementById('ttSoDem').textContent = soDem + ' đêm';
            document.getElementById('ttTamTinh').textContent = formatVnd(soDem * gia);
        } else {
            document.getElementById('ttSoDem').textContent = 'Chọn ngày đến & đi';
            document.getElementById('ttTamTinh').textContent = '-';
        }
        box.style.display = 'flex';
    }

    function xoaLoiModal() {
        var hop = document.getElementById('loiModalClient');
        if (hop) {
            hop.style.display = 'none';
            hop.textContent = '';
        }
        ['loaiPhongId', 'ngayDen', 'ngayDi'].forEach(function (id) {
            var el = document.getElementById(id);
            if (el) el.classList.remove('is-invalid');
        });
    }

    function hienLoiModal(msg, el) {
        var hop = document.getElementById('loiModalClient');
        if (hop) {
            hop.textContent = msg;
            hop.style.display = 'block';
        }
        if (el) {
            el.classList.add('is-invalid');
            el.focus();
        }
    }

    function kiemTraDatPhongModal() {
        xoaLoiModal();
        var sel = document.getElementById('loaiPhongId');
        var oDen = document.getElementById('ngayDen');
        var oDi = document.getElementById('ngayDi');

        if (!sel || sel.value === '0' || !sel.value) {
            hienLoiModal('Vui lòng chọn loại phòng.', sel);
            return false;
        }
        var dDen = parseIsoDate(oDen.value);
        if (!dDen) {
            hienLoiModal('Vui lòng chọn ngày đến.', oDen);
            return false;
        }
        var dDi = parseIsoDate(oDi.value);
        if (!dDi) {
            hienLoiModal('Vui lòng chọn ngày đi.', oDi);
            return false;
        }
        if (dDi <= dDen) {
            hienLoiModal('Ngày đi phải sau ngày đến ít nhất 1 ngày.', oDi);
            return false;
        }
        return true;
    }

    function moModalDatPhong() {
        var modal = document.getElementById('modalDatPhong');
        if (!modal) return;
        document.body.classList.add('modal-open');
        modal.classList.add('is-open');
        capNhatTamTinh();
        var sel = document.getElementById('loaiPhongId');
        if (sel) sel.focus();
    }

    function dongModalDatPhong() {
        var modal = document.getElementById('modalDatPhong');
        if (!modal) return;
        modal.classList.remove('is-open');
        document.body.classList.remove('modal-open');
    }

    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape') dongModalDatPhong();
    });

    (function initDatPhongModal() {
        var homNay = formatIsoDate(new Date());
        var oDen = document.getElementById('ngayDen');
        if (oDen && !oDen.value) oDen.min = homNay;
        dongBoNgayDi();
        capNhatTamTinh();

        ['loaiPhongId', 'ngayDen', 'ngayDi'].forEach(function (id) {
            var el = document.getElementById(id);
            if (!el) return;
            el.addEventListener('change', function () {
                this.classList.remove('is-invalid');
            });
        });

        var tuDongMo = ${moModalTuDong ? 'true' : 'false'};
        if (tuDongMo) {
            moModalDatPhong();
        }
    })();
</script>
</body>
</html>
