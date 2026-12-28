<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");

    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null)
            ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><%= quanLy ? "Quản lý dịch vụ" : "Danh mục dịch vụ" %> - YOU'LL NEVER WALK ALONE HOTEL</title>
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

        /* Alert nâng cấp */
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
        }
        .ynwa-alert__close {
            border: none;
            background: transparent;
            color: currentColor;
            opacity: 0.58;
            font-size: 19px;
            line-height: 1;
            padding: 3px 6px;
            border-radius: 6px;
            cursor: pointer;
            flex-shrink: 0;
            transition: opacity 0.15s ease, background 0.15s ease;
        }
        .ynwa-alert__close:hover {
            opacity: 1;
            background: rgba(0, 0, 0, 0.06);
        }

        .inline-form-error {
            padding: 10px 14px;
            margin-bottom: 14px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            background: #FFF6F5;
            color: #912018;
            border: 1px solid #F3C4BF;
            border-left: 4px solid #D92D20;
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
        }
        .ynwa-modal__close {
            border: none;
            background: transparent;
            color: var(--text-muted, #76695E);
            font-size: 20px;
            line-height: 1;
            padding: 4px 7px;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.15s ease, color 0.15s ease;
        }
        .ynwa-modal__close:hover {
            background: var(--sand-100, #F4EDE4);
            color: var(--espresso-900, #1F1712);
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
        }
        .ynwa-modal__note {
            font-size: 13px;
            line-height: 1.5;
            padding: 10px 12px;
            border-radius: 10px;
            background: #FFF6F5;
            color: #912018;
            border: 1px solid #F3C4BF;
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

        /* Hero */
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

        /* Form thêm / sửa inline */
        .inline-panel {
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF7F2 100%);
            border: 1.5px solid var(--sand-300, #DCC1AA);
            border-left: 4px solid var(--sand-500, #B68D65);
            border-radius: var(--radius-lg, 14px);
            padding: 20px 24px;
            margin-bottom: 20px;
            box-shadow: var(--shadow-sm, 0 2px 10px rgba(22, 16, 12, 0.04));
        }
        .inline-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            padding-bottom: 12px;
            margin-bottom: 16px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
        }
        .inline-card-header h4 {
            margin: 0;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 15.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .inline-form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(195px, 1fr));
            gap: 14px;
            align-items: start;
            margin-bottom: 16px;
        }
        .field-box {
            display: flex;
            flex-direction: column;
            gap: 6px;
            font-size: 12.5px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }
        .field-box input[type="text"],
        .field-box select {
            height: 38px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            background: #FFFFFF;
            color: var(--text-dark, #1E1712);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .field-box input[type="text"]:focus,
        .field-box select:focus {
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }
        .field-box input[type="text"].is-invalid {
            border-color: #DC2626;
            background: #FFF9F9;
            box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.14);
        }
        .field-hint {
            font-size: 11.5px;
            font-weight: 500;
            color: var(--text-muted, #76695E);
            line-height: 1.3;
        }
        .checkbox-card {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            height: 38px;
            padding: 0 14px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            background: #FFFFFF;
            font-size: 13.5px;
            font-weight: 600;
            color: var(--espresso-800, #2E2219);
            cursor: pointer;
            user-select: none;
            transition: var(--transition, all 0.22s ease);
        }
        .checkbox-card:hover {
            border-color: var(--sand-400, #C9A58E);
            background: #FFFDF9;
        }
        .checkbox-card input[type="checkbox"] {
            width: 16px;
            height: 16px;
            accent-color: var(--sand-600, #8F6844);
            cursor: pointer;
            margin: 0;
        }
        .inline-form-actions {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        /* Panel lọc */
        .filter-panel {
            padding: 16px 22px;
        }
        .filter-group {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .search-wrap {
            position: relative;
            display: flex;
            align-items: center;
            flex: 1 1 260px;
            max-width: 340px;
        }
        .search-wrap svg {
            position: absolute;
            left: 12px;
            color: var(--text-muted, #76695E);
            pointer-events: none;
        }
        .filter-group input[type="text"] {
            width: 100%;
            height: 38px;
            padding: 0 12px 0 36px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            background: #FCFAF7;
            color: var(--text-dark, #1E1712);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .filter-group select {
            height: 38px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            background: #FCFAF7;
            color: var(--text-dark, #1E1712);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .filter-group input[type="text"]:focus,
        .filter-group select:focus {
            background: #FFFFFF;
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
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
        .price-val {
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }

        /* Badge loại dịch vụ */
        .cat-chip {
            display: inline-flex;
            align-items: center;
            padding: 3px 10px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
            border: 1px solid transparent;
        }
        .cat-phong { background: var(--sand-50, #FAF7F2); border-color: var(--sand-200, #EADBCB); color: var(--espresso-700, #4A3525); }
        .cat-spa { background: #F5F0FF; border-color: #E2D6FA; color: #6D28D9; }
        .cat-hop { background: var(--info-bg, #E8F1FD); border-color: #C5DCFA; color: var(--info-text, #1D4ED8); }
        .cat-duadon { background: var(--warn-bg, #FEF5DC); border-color: #F6DFA0; color: var(--warn-text, #92400E); }
        .cat-other { background: var(--muted-bg, #EFECE8); border-color: #DDD6CE; color: var(--muted-text, #574F49); }

        /* Badge trạng thái đồng màu home.jsp & phong.jsp */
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
        .badge-ok { background: var(--ok-bg, #E6F6EC); color: var(--ok-text, #166534); }
        .badge-out { background: var(--muted-bg, #EFECE8); color: var(--muted-text, #574F49); }
        .badge-ok::before,
        .badge-out::before {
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

        @media (max-width: 720px) {
            .search-wrap {
                max-width: 100%;
                width: 100%;
            }
            .filter-group select {
                width: 100%;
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
            <h2><%= quanLy ? "Quản lý dịch vụ" : "Danh mục dịch vụ" %></h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <c:choose><c:when test="${sessionScope.user.vaiTro == 'QUAN_LY'}">Quản lý</c:when><c:when test="${sessionScope.user.vaiTro == 'LE_TAN'}">Lễ tân</c:when><c:when test="${sessionScope.user.vaiTro == 'KHACH_HANG'}">Khách hàng</c:when><c:otherwise>Không xác định</c:otherwise></c:choose></span>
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

            <div class="panel dash-hero">
                <div class="toolbar">
                    <div>
                        <div class="pretitle">Tiện ích &amp; dịch vụ khách sạn</div>
                        <h3><%= quanLy ? "Danh mục &amp; bảng giá dịch vụ" : "Tra cứu &amp; gọi dịch vụ cho phòng" %></h3>
                    </div>
                    <div class="dash-hero-actions">
                        <% if (!quanLy) { %>
                            <a href="<%= ctx %>/letan/goidichvu" class="btn-outline-ynwa">
                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M18 8h1a4 4 0 0 1 0 8h-1"/><path d="M2 8h16v9a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4V8z"/><line x1="6" y1="1" x2="6" y2="4"/><line x1="10" y1="1" x2="10" y2="4"/><line x1="14" y1="1" x2="14" y2="4"/></svg>
                                + Gọi dịch vụ cho phòng
                            </a>
                        <% } else { %>
                            <button type="button" class="btn-primary-ynwa" onclick="moFormThemDV()">+ Thêm dịch vụ</button>
                        <% } %>
                    </div>
                </div>
            </div>

            <% if (quanLy) { %>
            <!-- KHUNG FORM THÊM / SỬA DỊCH VỤ NGAY TRÊN 1 TRANG -->
            <div id="khungFormDichVu" class="inline-panel" style="display: none;">
                <div class="inline-card-header">
                    <h4 id="tieuDeFormDV">Thêm dịch vụ mới</h4>
                    <button type="button" class="btn-outline-ynwa btn-row" onclick="dongFormDV()">Đóng</button>
                </div>

                <div id="loiFormDV" class="inline-form-error" style="display: none;"></div>

                <form id="formDichVu" action="<%= prefix %>/dichvu" method="post" novalidate onsubmit="return kiemTraFormDV()">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <input type="hidden" name="id" id="formDichVuId" value="">

                    <div class="inline-form-grid">
                        <div class="field-box">
                            <label for="formTenDichVu">Tên dịch vụ *</label>
                            <input type="text" name="tenDichVu" id="formTenDichVu" placeholder="VD: Giặt ủi, Massage..." required>
                        </div>

                        <div class="field-box">
                            <label for="formLoaiDV">Loại dịch vụ</label>
                            <select name="loai" id="formLoaiDV">
                                <option value="PHONG">Dịch vụ phòng</option>
                                <option value="SPA">Spa</option>
                                <option value="PHONG_HOP">Phòng họp</option>
                                <option value="DUA_DON">Đưa đón</option>
                            </select>
                        </div>

                        <div class="field-box">
                            <label for="formDonGia">Đơn giá (VNĐ) *</label>
                            <input type="text" name="donGia" id="formDonGia" inputmode="numeric" autocomplete="off" placeholder="VD: 100000" required>
                            <span class="field-hint">Nhập số nguyên liền (VD: 150000), tối đa 10.000.000.000 đ.</span>
                        </div>

                        <div class="field-box">
                            <label>Trạng thái kinh doanh</label>
                            <label class="checkbox-card" for="formDangBan">
                                <input type="checkbox" name="dangBan" id="formDangBan" checked>
                                <span>Đang bán</span>
                            </label>
                        </div>
                    </div>

                    <div class="inline-form-actions">
                        <button type="submit" class="btn-primary-ynwa">Lưu dịch vụ</button>
                        <button type="button" class="btn-outline-ynwa" onclick="dongFormDV()">Hủy</button>
                    </div>
                </form>
            </div>
            <% } %>

            <!-- BỘ LỌC NHANH -->
            <div class="panel filter-panel">
                <div class="filter-group">
                    <div class="search-wrap">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                        <input type="text" id="oTimDichVu" placeholder="Tìm tên dịch vụ, loại..." onkeyup="locDichVu()">
                    </div>

                    <select id="locLoaiDV" onchange="locDichVu()">
                        <option value="">-- Tất cả loại --</option>
                        <option value="PHONG">Dịch vụ phòng</option>
                        <option value="SPA">Spa</option>
                        <option value="PHONG_HOP">Phòng họp</option>
                        <option value="DUA_DON">Đưa đón</option>
                    </select>

                    <select id="locTrangThaiDV" onchange="locDichVu()">
                        <option value="">-- Tất cả trạng thái --</option>
                        <option value="true">Đang bán</option>
                        <option value="false">Ngừng bán</option>
                    </select>

                    <button type="button" class="btn-outline-ynwa" onclick="xoaLocDichVu()">Xóa lọc</button>
                </div>
            </div>

            <!-- ĐẾM TỔNG SỐ DỊCH VỤ -->
            <c:set var="soDichVu" value="0"/>
            <c:forEach var="tmpCount" items="${dsDichVu}">
                <c:set var="soDichVu" value="${soDichVu + 1}"/>
            </c:forEach>

            <!-- DANH MỤC DỊCH VỤ -->
            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <span class="head-icon" aria-hidden="true">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8h1a4 4 0 0 1 0 8h-1"/><path d="M2 8h16v9a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4V8z"/><line x1="6" y1="1" x2="6" y2="4"/><line x1="10" y1="1" x2="10" y2="4"/><line x1="14" y1="1" x2="14" y2="4"/></svg>
                        </span>
                        <h3>Danh sách dịch vụ</h3>
                    </div>
                    <span class="count-chip" id="soDichVuHienThi">${soDichVu} dịch vụ</span>
                </div>

                <div class="table-responsive">
                    <table id="bangDichVu">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Tên dịch vụ</th>
                                <th>Loại</th>
                                <th class="num-col">Đơn giá</th>
                                <th>Trạng thái</th>
                                <th class="actions-col">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsDichVu}">
                                    <tr><td colspan="6" class="empty">Chưa có dữ liệu dịch vụ</td></tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="s" items="${dsDichVu}">
                                        <tr class="dong-dichvu" data-loai="${s.loai}" data-dangban="${s.dangBan}">
                                            <td><strong>#${s.id}</strong></td>
                                            <td><strong><c:out value="${s.tenDichVu}"/></strong></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${s.loai == 'PHONG'}">
                                                        <span class="cat-chip cat-phong">Dịch vụ phòng</span>
                                                    </c:when>
                                                    <c:when test="${s.loai == 'SPA'}">
                                                        <span class="cat-chip cat-spa">Spa</span>
                                                    </c:when>
                                                    <c:when test="${s.loai == 'PHONG_HOP'}">
                                                        <span class="cat-chip cat-hop">Phòng họp</span>
                                                    </c:when>
                                                    <c:when test="${s.loai == 'DUA_DON'}">
                                                        <span class="cat-chip cat-duadon">Đưa đón</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="cat-chip cat-other"><c:out value="${s.loai}"/></span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="num-col price-val">
                                                <c:choose>
                                                    <c:when test="${s.donGia != null}">
                                                        <fmt:formatNumber value="${s.donGia}" pattern="#,##0"/> đ
                                                    </c:when>
                                                    <c:otherwise>-</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${s.dangBan}">
                                                        <span class="badge badge-ok">Đang bán</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-out">Ngừng bán</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <% if (!quanLy) { %>
                                                        <c:choose>
                                                            <c:when test="${s.dangBan}">
                                                                <a href="<%= ctx %>/letan/goidichvu?dichVuId=${s.id}" class="btn-primary-ynwa btn-row">Gọi cho phòng</a>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span style="font-size: 12px; color: var(--text-muted, #76695E);">&mdash;</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    <% } else { %>
                                                        <button type="button" class="btn-outline-ynwa btn-row js-btn-sua-dv"
                                                                data-id="${s.id}"
                                                                data-ten="<c:out value='${s.tenDichVu}'/>"
                                                                data-loai="${s.loai}"
                                                                data-gia="<c:if test='${s.donGia != null}'><fmt:formatNumber value='${s.donGia}' pattern='0' groupingUsed='false'/></c:if>"
                                                                data-dangban="${s.dangBan}"
                                                                onclick="moFormSuaDV(this)">
                                                            Sửa
                                                        </button>
                                                        <form action="<%= prefix %>/dichvu" method="post" style="display:inline">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="xoa">
                                                            <input type="hidden" name="id" value="${s.id}">
                                                            <button type="button" class="btn-danger-ynwa btn-row"
                                                                    data-id="${s.id}"
                                                                    data-ten="<c:out value='${s.tenDichVu}'/>"
                                                                    data-loai="${s.loai}"
                                                                    data-gia="<c:if test='${s.donGia != null}'><fmt:formatNumber value='${s.donGia}' pattern='#,##0'/> đ</c:if>"
                                                                    data-dangban="${s.dangBan}"
                                                                    onclick="moModalXoaDV(this)">
                                                                Xóa
                                                            </button>
                                                        </form>
                                                    <% } %>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <tr id="dongKhongTimThay" style="display: none;">
                                        <td colspan="6" class="empty">Không tìm thấy dịch vụ phù hợp bộ lọc</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

</div>

<% if (quanLy) { %>
<div id="modalXoaDV" class="ynwa-modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modalXoaTitle" aria-hidden="true">
    <div class="ynwa-modal">
        <div class="ynwa-modal__head">
            <span class="ynwa-modal__icon" aria-hidden="true">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"/><path d="M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/><path d="M10 11v6"/><path d="M14 11v6"/><path d="M9 6V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/></svg>
            </span>
            <div class="ynwa-modal__titles">
                <h4 id="modalXoaTitle">Xác nhận xóa dịch vụ</h4>
                <p>Kiểm tra kỹ thông tin trước khi tiếp tục.</p>
            </div>
            <button type="button" class="ynwa-modal__close" aria-label="Đóng" onclick="dongModalXoaDV()">&times;</button>
        </div>

        <div class="ynwa-modal__body">
            <div class="ynwa-modal__target">
                <div>
                    <div class="ynwa-modal__target-name" id="modalXoaTen">-</div>
                    <div class="ynwa-modal__target-meta" id="modalXoaMeta">-</div>
                </div>
                <span id="modalXoaBadge" class="badge badge-out">Ngừng bán</span>
            </div>
            <div id="modalXoaGhiChu" class="ynwa-modal__note">
                Dịch vụ sẽ được gỡ khỏi danh sách quản lý. Lịch sử hoá đơn cũ vẫn được giữ nguyên.
            </div>
        </div>

        <div class="ynwa-modal__foot">
            <button type="button" id="btnSuaTuModalDV" class="btn-outline-ynwa" style="display:none;" onclick="chuyenSangSuaTuModal()">Sửa trạng thái</button>
            <button type="button" id="btnHuyXoaDV" class="btn-outline-ynwa" onclick="dongModalXoaDV()">Hủy</button>
            <button type="button" id="btnXacNhanXoaDV" class="btn-danger-solid-ynwa" onclick="xacNhanXoaDV()">Xác nhận xóa</button>
        </div>
    </div>
</div>
<% } %>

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

    <% if (quanLy) { %>
    var GIA_TOI_DA_STR = '10000000000';
    var LOAI_DV_LABEL = {
        PHONG: 'Dịch vụ phòng',
        SPA: 'Spa',
        PHONG_HOP: 'Phòng họp',
        DUA_DON: 'Đưa đón'
    };

    var formCanXoaDV = null;
    var nutMoModalXoa = null;
    var nutSuaTuModal = null;

    function xoaLoiFormDV() {
        var hopLoi = document.getElementById('loiFormDV');
        if (hopLoi) {
            hopLoi.style.display = 'none';
            hopLoi.textContent = '';
        }
        document.getElementById('formTenDichVu').classList.remove('is-invalid');
        document.getElementById('formDonGia').classList.remove('is-invalid');
    }

    function hienLoiFormDV(thongBao, oInput) {
        var hopLoi = document.getElementById('loiFormDV');
        if (hopLoi) {
            hopLoi.textContent = thongBao;
            hopLoi.style.display = 'block';
        }
        if (oInput) {
            oInput.classList.add('is-invalid');
            oInput.focus();
        }
    }

    function kiemTraFormDV() {
        xoaLoiFormDV();

        var oTen = document.getElementById('formTenDichVu');
        var oGia = document.getElementById('formDonGia');
        var ten = (oTen.value || '').trim();
        var gia = (oGia.value || '').trim();

        if (!ten) {
            hienLoiFormDV('Vui lòng nhập tên dịch vụ.', oTen);
            return false;
        }
        if (!gia) {
            hienLoiFormDV('Vui lòng nhập đơn giá.', oGia);
            return false;
        }
        if (!/^\d+$/.test(gia)) {
            hienLoiFormDV('Đơn giá phải là số nguyên liền (VD: 150000), không nhập chữ, ký tự đặc biệt hay dấu chấm/phẩy.', oGia);
            return false;
        }

        var giaChuan = gia.replace(/^0+/, '');
        if (!giaChuan) {
            hienLoiFormDV('Đơn giá phải lớn hơn 0.', oGia);
            return false;
        }
        if (giaChuan.length > GIA_TOI_DA_STR.length ||
                (giaChuan.length === GIA_TOI_DA_STR.length && giaChuan > GIA_TOI_DA_STR)) {
            hienLoiFormDV('Đơn giá quá lớn (tối đa 10.000.000.000 đ).', oGia);
            return false;
        }

        oTen.value = ten;
        oGia.value = giaChuan;
        return true;
    }

    document.getElementById('formTenDichVu').addEventListener('input', function () {
        this.classList.remove('is-invalid');
        if (!document.getElementById('formDonGia').classList.contains('is-invalid')) {
            var hopLoi = document.getElementById('loiFormDV');
            if (hopLoi) hopLoi.style.display = 'none';
        }
    });

    document.getElementById('formDonGia').addEventListener('input', function () {
        this.classList.remove('is-invalid');
        if (!document.getElementById('formTenDichVu').classList.contains('is-invalid')) {
            var hopLoi = document.getElementById('loiFormDV');
            if (hopLoi) hopLoi.style.display = 'none';
        }
    });

    function moFormThemDV() {
        xoaLoiFormDV();
        document.getElementById('tieuDeFormDV').textContent = 'Thêm dịch vụ mới';
        document.getElementById('formDichVuId').value = '';
        document.getElementById('formTenDichVu').value = '';
        document.getElementById('formLoaiDV').value = 'PHONG';
        document.getElementById('formDonGia').value = '';
        document.getElementById('formDangBan').checked = true;

        var khung = document.getElementById('khungFormDichVu');
        khung.style.display = 'block';
        khung.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        document.getElementById('formTenDichVu').focus();
    }

    function moFormSuaDV(btn) {
        xoaLoiFormDV();
        document.getElementById('tieuDeFormDV').textContent = 'Sửa dịch vụ #' + btn.dataset.id;
        document.getElementById('formDichVuId').value = btn.dataset.id;
        document.getElementById('formTenDichVu').value = btn.dataset.ten || '';
        document.getElementById('formLoaiDV').value = btn.dataset.loai || 'PHONG';

        var giaGoc = (btn.dataset.gia || '').trim();
        if (/^\d+\.0+$/.test(giaGoc)) {
            giaGoc = giaGoc.replace(/\.0+$/, '');
        }
        document.getElementById('formDonGia').value = giaGoc;
        document.getElementById('formDangBan').checked = (btn.dataset.dangban === 'true');

        var khung = document.getElementById('khungFormDichVu');
        khung.style.display = 'block';
        khung.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        document.getElementById('formTenDichVu').focus();
    }

    function dongFormDV() {
        xoaLoiFormDV();
        document.getElementById('khungFormDichVu').style.display = 'none';
    }

    function moModalXoaDV(btn) {
        nutMoModalXoa = btn;
        formCanXoaDV = btn.closest('form');
        var dong = btn.closest('tr');
        nutSuaTuModal = dong ? dong.querySelector('.js-btn-sua-dv') : null;

        var id = btn.dataset.id || '';
        var ten = btn.dataset.ten || '';
        var loai = btn.dataset.loai || '';
        var tenLoai = LOAI_DV_LABEL[loai] || loai;
        var gia = btn.dataset.gia || '-';
        var dangBan = btn.dataset.dangban === 'true';

        document.getElementById('modalXoaTen').textContent = ten;
        document.getElementById('modalXoaMeta').textContent =
            'Mã #' + id + (tenLoai ? ' • ' + tenLoai : '') + ' • ' + gia;

        var badge = document.getElementById('modalXoaBadge');
        var note = document.getElementById('modalXoaGhiChu');
        var btnSua = document.getElementById('btnSuaTuModalDV');

        if (dangBan) {
            badge.className = 'badge badge-ok';
            badge.textContent = 'Đang bán';
            note.className = 'ynwa-modal__note ynwa-modal__note--warn';
            note.textContent = 'Dịch vụ đang bật "Đang bán". Nếu đã từng phát sinh sử dụng, hãy bấm "Sửa trạng thái" để bỏ tick "Đang bán" trước khi xóa.';
            if (btnSua) btnSua.style.display = nutSuaTuModal ? '' : 'none';
        } else {
            badge.className = 'badge badge-out';
            badge.textContent = 'Ngừng bán';
            note.className = 'ynwa-modal__note';
            note.textContent = 'Dịch vụ đang ở trạng thái Ngừng bán. Xác nhận sẽ gỡ dịch vụ này khỏi danh sách quản lý (lịch sử hoá đơn cũ vẫn giữ nguyên).';
            if (btnSua) btnSua.style.display = 'none';
        }

        var btnOk = document.getElementById('btnXacNhanXoaDV');
        btnOk.disabled = false;
        btnOk.textContent = 'Xác nhận xóa';

        var modal = document.getElementById('modalXoaDV');
        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        document.getElementById('btnHuyXoaDV').focus();
    }

    function dongModalXoaDV(khongTraFocus) {
        var modal = document.getElementById('modalXoaDV');
        if (!modal) return;
        modal.classList.remove('is-open');
        modal.setAttribute('aria-hidden', 'true');
        var nutCu = nutMoModalXoa;
        formCanXoaDV = null;
        nutMoModalXoa = null;
        nutSuaTuModal = null;
        if (!khongTraFocus && nutCu) {
            nutCu.focus();
        }
    }

    function chuyenSangSuaTuModal() {
        var btnSuaRow = nutSuaTuModal;
        dongModalXoaDV(true);
        if (btnSuaRow) {
            moFormSuaDV(btnSuaRow);
        }
    }

    function xacNhanXoaDV() {
        if (!formCanXoaDV) return;
        var btnOk = document.getElementById('btnXacNhanXoaDV');
        btnOk.disabled = true;
        btnOk.textContent = 'Đang xóa...';
        formCanXoaDV.submit();
    }

    document.getElementById('modalXoaDV').addEventListener('click', function (e) {
        if (e.target === this) dongModalXoaDV();
    });

    document.addEventListener('keydown', function (e) {
        var modal = document.getElementById('modalXoaDV');
        if (e.key === 'Escape' && modal && modal.classList.contains('is-open')) {
            dongModalXoaDV();
        }
    });
    <% } %>

    function locDichVu() {
        var tuKhoa = (document.getElementById('oTimDichVu').value || '').toLowerCase().trim();
        var loai = document.getElementById('locLoaiDV').value;
        var trangThai = document.getElementById('locTrangThaiDV').value;

        var cacDong = document.querySelectorAll('#bangDichVu .dong-dichvu');
        var dem = 0;

        for (var i = 0; i < cacDong.length; i++) {
            var dong = cacDong[i];
            var noiDung = (dong.textContent || '').toLowerCase();
            var khopText = !tuKhoa || noiDung.indexOf(tuKhoa) > -1;
            var khopLoai = !loai || dong.dataset.loai === loai;
            var khopTT = !trangThai || dong.dataset.dangban === trangThai;

            var hien = khopText && khopLoai && khopTT;
            dong.style.display = hien ? '' : 'none';
            if (hien) dem++;
        }

        var chip = document.getElementById('soDichVuHienThi');
        if (chip) chip.textContent = dem + ' dịch vụ';

        var dongTrong = document.getElementById('dongKhongTimThay');
        if (dongTrong) dongTrong.style.display = (dem === 0 && cacDong.length > 0) ? '' : 'none';
    }

    function xoaLocDichVu() {
        document.getElementById('oTimDichVu').value = '';
        document.getElementById('locLoaiDV').value = '';
        document.getElementById('locTrangThaiDV').value = '';
        locDichVu();
    }
</script>
</body>
</html>
