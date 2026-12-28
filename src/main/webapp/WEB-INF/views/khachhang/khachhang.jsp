<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String relativeBase = (quanLy ? "/quanly" : "/letan") + "/khachhang";
    String baseUrl = ctx + relativeBase;
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String vaiTroLabel = quanLy ? "Quản lý" : (currentUser != null && "LE_TAN".equals(currentUser.getVaiTro()) ? "Lễ tân" : (currentUser != null && "KHACH_HANG".equals(currentUser.getVaiTro()) ? "Khách hàng" : "Không xác định"));
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : (quanLy ? "Q" : "L");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý khách hàng - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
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

        /* Khung thêm mới */
        .form-card {
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            border-left: 4px solid var(--sand-500);
        }
        .form-card .panel-head-row {
            border-bottom: 1px dashed var(--sand-200);
            margin-bottom: 18px;
        }
        .inline-form-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 16px 18px;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 0;
        }
        .form-field.span-2 {
            grid-column: span 2;
        }
        .form-field label {
            font-size: 12.5px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .form-field input {
            width: 100%;
            height: 41px;
            padding: 0 13px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            background: #FFFFFF;
            color: var(--espresso-900);
            font-family: var(--font-1);
            font-size: 13.5px;
            outline: none;
            box-sizing: border-box;
            transition: var(--transition);
        }
        .form-field input:focus {
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }
        .form-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 18px;
            padding-top: 14px;
            border-top: 1px solid var(--sand-200);
        }

        /* Thanh tìm kiếm */
        .toolbar-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }
        .search-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
            flex: 1;
            min-width: 240px;
        }
        .search-bar input {
            flex: 1;
            min-width: 220px;
            max-width: 340px;
            height: 38px;
            padding: 0 13px;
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

        /* Nút */
        .btn-primary-ynwa {
            height: 38px;
            padding: 0 18px;
            margin-left: 0;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13.5px;
            font-weight: 700;
            line-height: 1;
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
        .btn-dark-ynwa {
            height: 38px;
            padding: 0 16px;
            margin-left: 0;
            border-radius: 10px;
            border: none;
            background: var(--espresso-800);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            line-height: 1;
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
        .btn-outline-ynwa {
            height: 32px;
            padding: 0 12px;
            margin-left: 0;
            border-radius: 8px;
            border: 1.5px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            line-height: 1;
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
        .btn-outline-ynwa.btn-lg {
            height: 38px;
            padding: 0 16px;
            border-radius: 10px;
            font-size: 13px;
        }
        .btn-danger-ynwa {
            height: 32px;
            padding: 0 12px;
            margin-left: 0;
            border-radius: 8px;
            border: 1.5px solid #F2B8B5;
            background: #FFF6F6;
            color: #B42318;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            line-height: 1;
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
        .btn-danger-solid-ynwa {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 38px;
            padding: 0 18px;
            margin-left: 0;
            border-radius: 10px;
            border: none;
            background: #C8281D;
            color: #FFFFFF;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            font-weight: 700;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: 0 4px 12px rgba(200, 40, 29, 0.24);
            transition: background 0.18s ease, transform 0.18s ease;
        }
        .btn-danger-solid-ynwa:hover:not(:disabled) {
            background: #A51D14;
            transform: translateY(-1px);
        }
        .btn-danger-solid-ynwa:disabled {
            opacity: 0.65;
            cursor: not-allowed;
            transform: none;
        }

        /* Alert nâng cấp đồng bộ dichvu.jsp */
        @keyframes ynwaSlideIn {
            from { opacity: 0; transform: translateY(-6px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .ynwa-alert {
            box-sizing: border-box;
            display: flex;
            align-items: flex-start;
            gap: 12px;
            padding: 13px 16px;
            margin-bottom: 18px;
            border-radius: 12px;
            font-size: 13.5px;
            line-height: 1.45;
            box-shadow: 0 4px 14px rgba(22, 16, 12, 0.06);
            animation: ynwaSlideIn 0.22s ease-out;
            transition: opacity 0.2s ease, transform 0.2s ease;
        }
        .ynwa-alert.is-closing {
            opacity: 0;
            transform: translateY(-6px);
        }
        .ynwa-alert--inline {
            margin-bottom: 16px;
            box-shadow: none;
        }
        .alert-box--error {
            background: #FFF6F5;
            color: #912018;
            border: 1px solid #F3C4BF;
            border-left: 4px solid #D92D20;
        }
        .alert-box--success {
            background: #F2FBF5;
            color: #166534;
            border: 1px solid #BCE5CA;
            border-left: 4px solid #16A34A;
        }
        .ynwa-alert__icon {
            width: 30px;
            height: 30px;
            border-radius: 9px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            margin-top: 1px;
        }
        .alert-box--error .ynwa-alert__icon {
            background: #FEE4E2;
            color: #D92D20;
        }
        .alert-box--success .ynwa-alert__icon {
            background: #DCFCE7;
            color: #16A34A;
        }
        .ynwa-alert__body {
            flex: 1;
            min-width: 0;
        }
        .ynwa-alert__title {
            font-weight: 700;
            font-size: 13.5px;
            margin-bottom: 2px;
        }
        .ynwa-alert__text {
            font-weight: 500;
            opacity: 0.94;
            white-space: normal;
            word-break: break-word;
        }
        .ynwa-alert__close {
            width: auto;
            min-height: 0;
            margin: 0;
            border: none;
            background: transparent;
            color: currentColor;
            opacity: 0.58;
            font-size: 19px;
            font-weight: 600;
            line-height: 1;
            padding: 3px 6px;
            border-radius: 6px;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            cursor: pointer;
            flex-shrink: 0;
            transition: opacity 0.15s ease, background 0.15s ease;
        }
        .ynwa-alert__close:hover {
            opacity: 1;
            background: rgba(0, 0, 0, 0.06);
            transform: none;
            box-shadow: none;
        }

        /* Modal xác nhận xóa (không dùng backdrop-filter để tối ưu FPS) */
        .ynwa-modal-backdrop {
            position: fixed;
            inset: 0;
            z-index: 1200;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
            background: rgba(24, 18, 13, 0.56);
            opacity: 0;
            pointer-events: none;
            transition: opacity 0.2s ease;
        }
        .ynwa-modal-backdrop.is-open {
            opacity: 1;
            pointer-events: auto;
        }
        .ynwa-modal {
            box-sizing: border-box;
            width: 100%;
            max-width: 468px;
            background: #FFFFFF;
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 22px 48px rgba(18, 12, 8, 0.28);
            transform: translateY(10px) scale(0.97);
            transition: transform 0.22s cubic-bezier(0.22, 1, 0.36, 1);
        }
        .ynwa-modal-backdrop.is-open .ynwa-modal {
            transform: translateY(0) scale(1);
        }
        .ynwa-modal__head {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            padding: 20px 22px 12px;
        }
        .ynwa-modal__icon {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            background: #FEE4E2;
            color: #C8281D;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .ynwa-modal__titles {
            flex: 1;
            min-width: 0;
        }
        .ynwa-modal__titles h4 {
            margin: 0 0 3px;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 16.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .ynwa-modal__titles p {
            margin: 0;
            font-size: 13px;
            color: var(--text-muted, #76695E);
            white-space: normal;
        }
        .ynwa-modal__close {
            width: auto;
            min-height: 0;
            margin: 0;
            border: none;
            background: transparent;
            color: var(--text-muted, #76695E);
            font-size: 20px;
            font-weight: 600;
            line-height: 1;
            padding: 4px 7px;
            border-radius: 8px;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            cursor: pointer;
            transition: background 0.15s ease, color 0.15s ease;
        }
        .ynwa-modal__close:hover {
            background: var(--sand-100, #F4EDE4);
            color: var(--espresso-900, #1F1712);
            transform: none;
            box-shadow: none;
        }
        .ynwa-modal__body {
            padding: 4px 22px 18px;
        }
        .ynwa-modal__target {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            padding: 12px 14px;
            margin-bottom: 12px;
            border-radius: 11px;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
        }
        .ynwa-modal__target-name {
            font-weight: 700;
            font-size: 14px;
            color: var(--espresso-900, #1F1712);
            word-break: break-word;
        }
        .ynwa-modal__target-meta {
            font-size: 12.5px;
            color: var(--text-muted, #76695E);
            margin-top: 2px;
            word-break: break-word;
        }
        .ynwa-modal__note {
            font-size: 13px;
            line-height: 1.5;
            padding: 10px 12px;
            border-radius: 10px;
            background: #FFF6F5;
            color: #912018;
            border: 1px solid #F3C4BF;
            white-space: normal;
        }
        .ynwa-modal__note--warn {
            background: var(--warn-bg, #FEF5DC);
            color: var(--warn-text, #92400E);
            border-color: #F6DFA0;
        }
        .ynwa-modal__foot {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 8px;
            flex-wrap: wrap;
            padding: 14px 22px 18px;
            background: #FCFAF7;
            border-top: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.08));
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

        .cus-id {
            font-family: var(--font-2);
            font-weight: 800;
            color: var(--espresso-900);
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
            flex-shrink: 0;
        }
        .st-yes { background: #DCFCE7; color: #166534; }
        .st-no { background: var(--sand-100); color: var(--espresso-800); }
        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
        }

        /* Phân trang */
        .pagination {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            align-items: center;
            justify-content: flex-end;
            margin-top: 18px;
            padding-top: 14px;
            border-top: 1px solid var(--border-hairline);
            font-size: 13px;
        }
        .pagination a {
            min-width: 34px;
            height: 34px;
            padding: 0 10px;
            border: 1.5px solid var(--sand-200);
            border-radius: 8px;
            text-decoration: none;
            color: var(--espresso-800);
            background: #FFFFFF;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
        }
        .pagination a:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
        }
        .pagination .active-page {
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            border-color: transparent;
            box-shadow: 0 3px 8px rgba(142, 101, 64, 0.25);
        }

        @media (max-width: 900px) {
            .inline-form-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
            .form-field.span-2 {
                grid-column: 1 / -1;
            }
        }
        @media (max-width: 620px) {
            .inline-form-grid {
                grid-template-columns: 1fr;
            }
            .ynwa-modal__foot {
                flex-direction: column-reverse;
                align-items: stretch;
            }
            .ynwa-modal__foot button {
                width: 100%;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Quản lý khách hàng</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <%= vaiTroLabel %></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div id="hopCanhBaoLoi" class="ynwa-alert alert-box--error" role="alert">
                    <span class="ynwa-alert__icon" aria-hidden="true">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                    </span>
                    <div class="ynwa-alert__body">
                        <div class="ynwa-alert__title">Không thể thực hiện thao tác</div>
                        <div class="ynwa-alert__text"><c:out value="${loi}"/></div>
                    </div>
                    <button type="button" class="ynwa-alert__close" aria-label="Đóng thông báo" onclick="dongCanhBao('hopCanhBaoLoi')">&times;</button>
                </div>
            </c:if>

            <c:set var="msgOk" value="${not empty thongBao ? thongBao : thanhCong}"/>
            <c:if test="${not empty msgOk}">
                <div id="hopCanhBaoOk" class="ynwa-alert alert-box--success" role="status">
                    <span class="ynwa-alert__icon" aria-hidden="true">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
                    </span>
                    <div class="ynwa-alert__body">
                        <div class="ynwa-alert__title">Thành công</div>
                        <div class="ynwa-alert__text"><c:out value="${msgOk}"/></div>
                    </div>
                    <button type="button" class="ynwa-alert__close" aria-label="Đóng thông báo" onclick="dongCanhBao('hopCanhBaoOk')">&times;</button>
                </div>
            </c:if>

            <div id="boxThemKhach" class="panel form-card" style="display: ${not empty loiThem ? 'block' : 'none'};">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                                <circle cx="9" cy="7" r="4"/>
                                <line x1="19" y1="8" x2="19" y2="14"/>
                                <line x1="22" y1="11" x2="16" y2="11"/>
                            </svg>
                        </div>
                        <h3>Thêm khách hàng mới</h3>
                    </div>
                </div>

                <c:if test="${not empty loiThem}">
                    <div id="hopLoiThemKH" class="ynwa-alert ynwa-alert--inline alert-box--error" role="alert">
                        <span class="ynwa-alert__icon" aria-hidden="true">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                        </span>
                        <div class="ynwa-alert__body">
                            <div class="ynwa-alert__title">Không thể thêm khách hàng</div>
                            <div class="ynwa-alert__text"><c:out value="${loiThem}"/></div>
                        </div>
                        <button type="button" class="ynwa-alert__close" aria-label="Đóng thông báo" onclick="dongCanhBao('hopLoiThemKH')">&times;</button>
                    </div>
                </c:if>

                <form method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                    <input type="hidden" name="action" value="luu">

                    <div class="inline-form-grid">
                        <div class="form-field">
                            <label for="addHoTen">Họ tên *</label>
                            <input type="text" id="addHoTen" name="hoTen" value="<c:out value='${khachNhap.hoTen}'/>" placeholder="Nhập họ tên khách..." required>
                        </div>

                        <div class="form-field">
                            <label for="addSdt">Số điện thoại *</label>
                            <input type="text" id="addSdt" name="sdt" value="<c:out value='${khachNhap.sdt}'/>" inputmode="tel" placeholder="VD: 0912345678" required>
                        </div>

                        <div class="form-field">
                            <label for="addCccd">CCCD</label>
                            <input type="text" id="addCccd" name="cccd" value="<c:out value='${khachNhap.cccd}'/>" inputmode="numeric" placeholder="Số căn cước công dân...">
                        </div>

                        <div class="form-field">
                            <label for="addEmail">Email</label>
                            <input type="email" id="addEmail" name="email" value="<c:out value='${khachNhap.email}'/>" placeholder="example@gmail.com">
                        </div>

                        <div class="form-field span-2">
                            <label for="addDiaChi">Địa chỉ</label>
                            <input type="text" id="addDiaChi" name="diaChi" value="<c:out value='${khachNhap.diaChi}'/>" placeholder="Tỉnh / Thành phố...">
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn-primary-ynwa">Lưu khách hàng</button>
                        <button type="button" class="btn-outline-ynwa btn-lg" onclick="toggleThemKhach()">Hủy</button>
                    </div>
                </form>
            </div>

            <div class="panel">

                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                                <circle cx="9" cy="7" r="4"/>
                                <path d="M22 21v-2a4 4 0 0 0-3-3.87"/>
                                <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                            </svg>
                        </div>
                        <h3>Danh sách khách hàng</h3>
                        <c:choose>
                            <c:when test="${tongTrang > 1}">
                                <span class="count-chip">Trang ${trang}/${tongTrang}</span>
                            </c:when>
                            <c:when test="${not empty dsKhachHang}">
                                <span class="count-chip">${dsKhachHang.size()} khách hàng</span>
                            </c:when>
                        </c:choose>
                    </div>
                    <button type="button" class="btn-primary-ynwa" onclick="toggleThemKhach()">+ Thêm khách hàng</button>
                </div>

                <div class="toolbar-bar">
                    <form method="get" action="<%= baseUrl %>" class="search-bar">
                        <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>" placeholder="Tìm tên, số điện thoại, CCCD...">
                        <button type="submit" class="btn-dark-ynwa">Tìm</button>
                        <c:if test="${not empty tuKhoa}">
                            <a href="<%= baseUrl %>" class="btn-outline-ynwa btn-lg">Xóa lọc</a>
                        </c:if>
                    </form>
                </div>

                <div class="table-wrap">
                    <table class="ynwa-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Họ tên</th>
                                <th>CCCD</th>
                                <th>SĐT</th>
                                <th>Email</th>
                                <th>Địa chỉ</th>
                                <th>Tài khoản</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsKhachHang}">
                                    <tr>
                                        <td colspan="8" class="empty" style="text-align: center; padding: 34px; color: var(--text-muted);">
                                            Không tìm thấy khách hàng phù hợp
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="kh" items="${dsKhachHang}">
                                        <tr>
                                            <td><span class="cus-id">#${kh.id}</span></td>
                                            <td><strong><c:out value="${kh.hoTen}"/></strong></td>
                                            <td style="color: var(--text-muted); white-space: nowrap;"><c:out value="${not empty kh.cccd ? kh.cccd : '-'}"/></td>
                                            <td style="white-space: nowrap;"><c:out value="${not empty kh.sdt ? kh.sdt : '-'}"/></td>
                                            <td style="color: var(--text-muted);"><c:out value="${not empty kh.email ? kh.email : '-'}"/></td>
                                            <td style="color: var(--text-muted);"><c:out value="${not empty kh.diaChi ? kh.diaChi : '-'}"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${kh.taiKhoanId != null}">
                                                        <span class="status-pill st-yes">Có</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-pill st-no">Không</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <a href="<%= baseUrl %>?action=sua&id=${kh.id}" class="btn-outline-ynwa">Sửa</a>
                                                    <form method="post" action="<%= baseUrl %>" style="display:inline;">
                                                        <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                                                        <input type="hidden" name="action" value="xoa">
                                                        <input type="hidden" name="id" value="${kh.id}">
                                                        <button type="button" class="btn-danger-ynwa"
                                                                data-id="${kh.id}"
                                                                data-ho-ten="<c:out value='${kh.hoTen}'/>"
                                                                data-sdt="<c:out value='${kh.sdt}'/>"
                                                                data-cccd="<c:out value='${kh.cccd}'/>"
                                                                data-email="<c:out value='${kh.email}'/>"
                                                                data-co-tk="${kh.taiKhoanId != null}"
                                                                onclick="moModalXoaKH(this)">Xóa</button>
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

                <c:if test="${tongTrang > 1}">
                    <div class="pagination">
                        <c:forEach begin="1" end="${tongTrang}" var="i">
                            <c:url var="pageUrl" value="<%= relativeBase %>">
                                <c:param name="tuKhoa" value="${tuKhoa}"/>
                                <c:param name="trang" value="${i}"/>
                            </c:url>
                            <a href="${pageUrl}" class="${i == trang ? 'active-page' : ''}">${i}</a>
                        </c:forEach>
                    </div>
                </c:if>

            </div>
        </div>
    </div>

</div>

<div id="modalXoaKH" class="ynwa-modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modalXoaKHTitle" aria-hidden="true">
    <div class="ynwa-modal">
        <div class="ynwa-modal__head">
            <span class="ynwa-modal__icon" aria-hidden="true">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/><path d="M10 11v6"/><path d="M14 11v6"/><path d="M9 6V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
            </span>
            <div class="ynwa-modal__titles">
                <h4 id="modalXoaKHTitle">Xác nhận xóa khách hàng</h4>
                <p>Kiểm tra kỹ thông tin trước khi tiếp tục.</p>
            </div>
            <button type="button" class="ynwa-modal__close" aria-label="Đóng" onclick="dongModalXoaKH()">&times;</button>
        </div>

        <div class="ynwa-modal__body">
            <div class="ynwa-modal__target">
                <div style="min-width: 0;">
                    <div class="ynwa-modal__target-name" id="modalXoaKHTen">-</div>
                    <div class="ynwa-modal__target-meta" id="modalXoaKHMeta">-</div>
                </div>
                <span id="modalXoaKHBadge" class="status-pill st-no">Chưa có TK</span>
            </div>
            <div id="modalXoaKHGhiChu" class="ynwa-modal__note">
                Hồ sơ khách hàng sẽ được xóa khỏi hệ thống. Nếu khách đã phát sinh đặt phòng hoặc hoá đơn, hệ thống sẽ giữ lại để đảm bảo dữ liệu.
            </div>
        </div>

        <div class="ynwa-modal__foot">
            <button type="button" id="btnHuyXoaKH" class="btn-outline-ynwa btn-lg" onclick="dongModalXoaKH()">Hủy</button>
            <button type="button" id="btnXacNhanXoaKH" class="btn-danger-solid-ynwa" onclick="xacNhanXoaKH()">Xác nhận xóa</button>
        </div>
    </div>
</div>

<script>
    function dongCanhBao(id) {
        var el = document.getElementById(id);
        if (!el) return;
        el.classList.add('is-closing');
        setTimeout(function () { el.style.display = 'none'; }, 200);
    }

    (function () {
        var okBanner = document.getElementById('hopCanhBaoOk');
        if (okBanner) {
            setTimeout(function () { dongCanhBao('hopCanhBaoOk'); }, 5000);
        }
    })();

    function toggleThemKhach() {
        var box = document.getElementById("boxThemKhach");
        if (!box) return;
        var mo = (window.getComputedStyle(box).display === "none");
        box.style.display = mo ? "block" : "none";
        if (mo) {
            box.scrollIntoView({ behavior: "smooth", block: "nearest" });
            var input = box.querySelector("input[name='hoTen']");
            if (input) input.focus();
        }
    }

    var formCanXoaKH = null;
    var nutMoModalXoaKH = null;
    var dangGuiXoaKH = false;

    function moModalXoaKH(btn) {
        nutMoModalXoaKH = btn;
        formCanXoaKH = btn.closest('form');
        dangGuiXoaKH = false;

        var id = btn.dataset.id || '';
        var hoTen = btn.dataset.hoTen || '';
        var sdt = btn.dataset.sdt || '';
        var cccd = btn.dataset.cccd || '';
        var email = btn.dataset.email || '';
        var coTK = btn.dataset.coTk === 'true';

        document.getElementById('modalXoaKHTen').textContent = hoTen;

        var meta = ['Mã #' + id];
        if (sdt) meta.push('SĐT: ' + sdt);
        if (cccd) meta.push('CCCD: ' + cccd);
        if (!sdt && !cccd && email) meta.push(email);
        document.getElementById('modalXoaKHMeta').textContent = meta.join(' • ');

        var badge = document.getElementById('modalXoaKHBadge');
        var note = document.getElementById('modalXoaKHGhiChu');
        if (coTK) {
            badge.className = 'status-pill st-yes';
            badge.textContent = 'Có tài khoản';
            note.className = 'ynwa-modal__note ynwa-modal__note--warn';
            note.textContent = 'Khách hàng này đang liên kết tài khoản đăng nhập. Thao tác xóa có thể bị chặn nếu vẫn còn dữ liệu tài khoản hoặc lịch sử đặt phòng liên quan.';
        } else {
            badge.className = 'status-pill st-no';
            badge.textContent = 'Chưa có TK';
            note.className = 'ynwa-modal__note';
            note.textContent = 'Hồ sơ khách hàng sẽ được xóa khỏi danh sách và không thể hoàn tác. Nếu khách đã phát sinh đặt phòng hoặc hoá đơn, hệ thống sẽ từ chối xóa để bảo toàn dữ liệu.';
        }

        var btnOk = document.getElementById('btnXacNhanXoaKH');
        btnOk.disabled = false;
        btnOk.textContent = 'Xác nhận xóa';

        var modal = document.getElementById('modalXoaKH');
        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        document.getElementById('btnHuyXoaKH').focus();
    }

    function dongModalXoaKH() {
        var modal = document.getElementById('modalXoaKH');
        if (!modal) return;
        modal.classList.remove('is-open');
        modal.setAttribute('aria-hidden', 'true');
        var nutCu = nutMoModalXoaKH;
        formCanXoaKH = null;
        nutMoModalXoaKH = null;
        dangGuiXoaKH = false;
        if (nutCu) nutCu.focus();
    }

    function xacNhanXoaKH() {
        if (!formCanXoaKH || dangGuiXoaKH) return;
        dangGuiXoaKH = true;
        var btnOk = document.getElementById('btnXacNhanXoaKH');
        btnOk.disabled = true;
        btnOk.textContent = 'Đang xóa...';
        formCanXoaKH.submit();
    }

    document.getElementById('modalXoaKH').addEventListener('click', function (e) {
        if (e.target === this) dongModalXoaKH();
    });

    document.addEventListener('keydown', function (e) {
        var modal = document.getElementById('modalXoaKH');
        if (e.key === 'Escape' && modal && modal.classList.contains('is-open')) {
            dongModalXoaKH();
        }
    });
</script>
</body>
</html>
