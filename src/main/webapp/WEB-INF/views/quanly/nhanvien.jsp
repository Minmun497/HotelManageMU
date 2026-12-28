<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String baseUrl = ctx + "/quanly/nhanvien";
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "Q";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý nhân viên - YOU'LL NEVER WALK ALONE HOTEL</title>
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

        /* Alert nâng cấp đồng bộ */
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

        /* Nút */
        .btn-primary-ynwa {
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
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            white-space: nowrap;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.22);
            transition: var(--transition, all 0.22s ease);
        }
        .btn-primary-ynwa:hover:not(:disabled) {
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }
        .btn-primary-ynwa:disabled {
            opacity: 0.65;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        .btn-outline-ynwa {
            height: 32px;
            padding: 0 12px;
            margin-left: 0;
            border-radius: 8px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: #FFFFFF;
            color: var(--espresso-800, #2E2219);
            font-family: var(--font-1, "Inter", sans-serif);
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
            gap: 5px;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition, all 0.22s ease);
        }
        .btn-outline-ynwa:hover:not(:disabled) {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            transform: none;
            box-shadow: none;
        }
        .btn-outline-ynwa:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }
        .btn-outline-ynwa.btn-lg {
            height: 38px;
            padding: 0 16px;
            border-radius: 10px;
            font-size: 13.5px;
        }
        .btn-dark-ynwa {
            height: 32px;
            padding: 0 12px;
            margin-left: 0;
            border-radius: 8px;
            border: none;
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 12.5px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition, all 0.22s ease);
        }
        .btn-dark-ynwa:hover {
            background: var(--espresso-900, #1F1712);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(26, 19, 14, 0.2);
        }
        .btn-danger-ynwa {
            height: 32px;
            padding: 0 12px;
            margin-left: 0;
            border-radius: 8px;
            border: 1.5px solid #F2B8B5;
            background: #FFF6F6;
            color: #B42318;
            font-family: var(--font-1, "Inter", sans-serif);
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
            transition: var(--transition, all 0.22s ease);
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
            box-shadow: none;
        }
        .btn-success-solid-ynwa {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 38px;
            padding: 0 18px;
            margin-left: 0;
            border-radius: 10px;
            border: none;
            background: #16A34A;
            color: #FFFFFF;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            font-weight: 700;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.24);
            transition: background 0.18s ease, transform 0.18s ease;
        }
        .btn-success-solid-ynwa:hover:not(:disabled) {
            background: #15803D;
            transform: translateY(-1px);
        }
        .btn-success-solid-ynwa:disabled {
            opacity: 0.65;
            cursor: not-allowed;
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

        .staff-code {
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
        .st-active { background: #DCFCE7; color: #166534; }
        .st-locked { background: #FEE2E2; color: #991B1B; }
        .st-role { background: var(--sand-100); color: var(--espresso-800); }

        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
        }

        /* Modal dùng chung (không dùng backdrop-filter để tối ưu FPS) */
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
        .ynwa-modal--compact {
            max-width: 440px;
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
        .ynwa-modal__head--divided {
            padding: 18px 22px 14px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.08));
            background: var(--sand-50, #FAF7F2);
            align-items: center;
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
        .ynwa-modal__icon--success {
            background: #DCFCE7;
            color: #15803D;
        }
        .ynwa-modal__icon--sand {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: var(--sand-100, #F4EDE4);
            color: var(--espresso-800, #2E2219);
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
        .ynwa-modal__body--form {
            padding: 20px 22px;
            display: flex;
            flex-direction: column;
            gap: 16px;
        }
        .ynwa-modal__target {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 12px;
            padding: 13px 14px;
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
            margin-top: 3px;
            line-height: 1.45;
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
        .ynwa-modal__note--ok {
            background: #F2FBF5;
            color: #166534;
            border-color: #BCE5CA;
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

        /* Form trong modal Đặt lại mật khẩu */
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }
        .form-field label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .form-field input {
            width: 100%;
            height: 43px;
            padding: 0 44px 0 14px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            font-family: var(--font-1);
            font-size: 14px;
            background: #FCFAF7;
            color: var(--espresso-900);
            outline: none;
            box-sizing: border-box;
            transition: var(--transition);
        }
        .form-field input:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }
        .form-field input.is-invalid {
            border-color: #DC2626;
            background: #FFF9F9;
        }
        .form-field input.is-invalid:focus {
            border-color: #DC2626;
            box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.14);
        }
        .form-field input.is-valid {
            border-color: #16A34A;
        }
        .field-hint {
            font-size: 11.8px;
            color: var(--text-muted);
        }
        .field-hint.is-err { color: #B42318; font-weight: 600; }
        .field-hint.is-ok { color: #166534; font-weight: 600; }

        .pw-wrap {
            position: relative;
            display: flex;
            align-items: center;
        }
        .pw-toggle {
            position: absolute;
            right: 8px;
            width: 30px;
            height: 30px;
            padding: 0;
            margin: 0;
            border: none;
            border-radius: 7px;
            background: transparent;
            color: var(--text-muted);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: none;
            text-transform: none;
            transition: var(--transition);
        }
        .pw-toggle:hover {
            background: var(--sand-100);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }

        @media (max-width: 620px) {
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
            <h2>Quản lý nhân viên</h2>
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

            <c:set var="msgOk" value="${not empty thongBao ? thongBao : (not empty thanhCong ? thanhCong : (param.ok == 'mk' ? 'Đã đặt lại mật khẩu thành công!' : ''))}"/>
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

            <div class="panel">

                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                                <circle cx="12" cy="10" r="3"/>
                            </svg>
                        </div>
                        <h3>Danh sách nhân viên</h3>
                        <c:if test="${not empty dsNhanVien}">
                            <span class="count-chip">${dsNhanVien.size()} nhân viên</span>
                        </c:if>
                    </div>
                    <a href="<%= baseUrl %>?action=them" class="btn-primary-ynwa">+ Thêm lễ tân</a>
                </div>

                <div class="table-wrap">
                    <table class="ynwa-table">
                        <thead>
                            <tr>
                                <th>Mã</th>
                                <th>Họ tên</th>
                                <th>SĐT</th>
                                <th>Chức vụ</th>
                                <th>Tài khoản</th>
                                <th>Trạng thái</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsNhanVien}">
                                    <tr>
                                        <td colspan="7" class="empty" style="text-align: center; padding: 34px; color: var(--text-muted);">
                                            Chưa có dữ liệu
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="nv" items="${dsNhanVien}">
                                        <c:set var="chucVuText" value="${not empty nv.chucVu ? nv.chucVu : (nv.vaiTro == 'QUAN_LY' ? 'Quản lý' : 'Lễ tân')}"/>
                                        <tr>
                                            <td><span class="staff-code">#NV<c:out value="${nv.id}"/></span></td>
                                            <td><strong><c:out value="${nv.hoTen}"/></strong></td>
                                            <td style="white-space: nowrap; color: var(--text-muted);"><c:out value="${not empty nv.sdt ? nv.sdt : '-'}"/></td>
                                            <td>
                                                <span class="status-pill st-role">
                                                    <c:out value="${chucVuText}"/>
                                                </span>
                                            </td>
                                            <td><c:out value="${not empty nv.tenDangNhap ? nv.tenDangNhap : '-'}"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${nv.trangThai == 'KHOA'}">
                                                        <span class="status-pill st-locked">Đã khóa</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-pill st-active">Hoạt động</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <a href="<%= baseUrl %>?action=sua&id=<c:out value='${nv.id}'/>" class="btn-outline-ynwa">Sửa</a>

                                                    <c:if test="${nv.taiKhoanId > 0 and nv.taiKhoanId != sessionScope.user.id}">
                                                        <form method="post" action="<%= baseUrl %>" style="display:inline;">
                                                            <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                                                            <input type="hidden" name="action" value="doitrangthai">
                                                            <input type="hidden" name="id" value="<c:out value='${nv.id}'/>">
                                                            <input type="hidden" name="trangThai" value="${nv.trangThai == 'KHOA' ? 'HOAT_DONG' : 'KHOA'}">
                                                            <button type="button"
                                                                    class="${nv.trangThai == 'KHOA' ? 'btn-outline-ynwa' : 'btn-danger-ynwa'}"
                                                                    data-mode="${nv.trangThai == 'KHOA' ? 'mokhoa' : 'khoa'}"
                                                                    data-id="<c:out value='${nv.id}'/>"
                                                                    data-ten="<c:out value='${nv.hoTen}'/>"
                                                                    data-user="<c:out value='${nv.tenDangNhap}'/>"
                                                                    data-sdt="<c:out value='${nv.sdt}'/>"
                                                                    data-chuc-vu="<c:out value='${chucVuText}'/>"
                                                                    onclick="moModalTrangThaiNV(this)">
                                                                ${nv.trangThai == 'KHOA' ? 'Mở khóa' : 'Khóa'}
                                                            </button>
                                                        </form>
                                                    </c:if>

                                                    <c:if test="${nv.vaiTro == 'LE_TAN'}">
                                                        <button type="button" class="btn-dark-ynwa"
                                                                data-id="<c:out value='${nv.id}'/>"
                                                                data-ten="<c:out value='${nv.hoTen}'/>"
                                                                data-user="<c:out value='${nv.tenDangNhap}'/>"
                                                                onclick="openResetModal(this)">
                                                            Đặt lại MK
                                                        </button>
                                                    </c:if>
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

<!-- MODAL XÁC NHẬN KHÓA / MỞ KHÓA TÀI KHOẢN -->
<div id="modalTrangThaiNV" class="ynwa-modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modalTTNVTitle" aria-hidden="true">
    <div class="ynwa-modal">
        <div class="ynwa-modal__head">
            <span id="modalTTNVIcon" class="ynwa-modal__icon" aria-hidden="true">
                <svg id="iconNVLock" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                <svg id="iconNVUnlock" style="display:none;" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 9.9-1"/></svg>
            </span>
            <div class="ynwa-modal__titles">
                <h4 id="modalTTNVTitle">Xác nhận khóa tài khoản</h4>
                <p id="modalTTNVSub">Kiểm tra kỹ thông tin nhân viên trước khi tiếp tục.</p>
            </div>
            <button type="button" class="ynwa-modal__close" aria-label="Đóng" onclick="dongModalTrangThaiNV()">&times;</button>
        </div>

        <div class="ynwa-modal__body">
            <div class="ynwa-modal__target">
                <div style="min-width: 0;">
                    <div class="ynwa-modal__target-name" id="modalTTNVTen">-</div>
                    <div class="ynwa-modal__target-meta" id="modalTTNVMeta">-</div>
                </div>
                <span id="modalTTNVBadge" class="status-pill st-active">Hoạt động</span>
            </div>
            <div id="modalTTNVGhiChu" class="ynwa-modal__note">
                Tài khoản này sẽ bị tạm khóa và không thể đăng nhập vào hệ thống cho đến khi được mở khóa lại.
            </div>
        </div>

        <div class="ynwa-modal__foot">
            <button type="button" id="btnHuyTTNV" class="btn-outline-ynwa btn-lg" onclick="dongModalTrangThaiNV()">Hủy</button>
            <button type="button" id="btnXacNhanTTNV" class="btn-danger-solid-ynwa" onclick="xacNhanTrangThaiNV()">Xác nhận khóa</button>
        </div>
    </div>
</div>

<!-- MODAL ĐẶT LẠI MẬT KHẨU -->
<div id="resetPwModal" class="ynwa-modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="resetModalTitle" aria-hidden="true">
    <div class="ynwa-modal ynwa-modal--compact">
        <div class="ynwa-modal__head ynwa-modal__head--divided">
            <div class="ynwa-modal__icon ynwa-modal__icon--sand" aria-hidden="true">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                    <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                </svg>
            </div>
            <div class="ynwa-modal__titles">
                <h4 id="resetModalTitle" style="margin-bottom: 1px;">Đặt lại mật khẩu</h4>
                <p><span id="resetStaffName"></span> (<strong id="resetStaffUser"></strong>)</p>
            </div>
            <button type="button" class="ynwa-modal__close" onclick="closeResetModal()" aria-label="Đóng">&times;</button>
        </div>

        <form id="resetPwForm" method="post" action="<%= baseUrl %>">
            <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
            <input type="hidden" name="action" value="datlaimatkhau">
            <input type="hidden" id="resetStaffId" name="id" value="">

            <div class="ynwa-modal__body ynwa-modal__body--form">
                <div class="form-field">
                    <label for="matKhauMoi">Mật khẩu mới *</label>
                    <div class="pw-wrap">
                        <input type="password" id="matKhauMoi" name="matKhauMoi" minlength="6" maxlength="72" placeholder="Tối thiểu 6 ký tự" autocomplete="new-password" required>
                        <button type="button" class="pw-toggle" onclick="togglePw('matKhauMoi', this)" aria-label="Hiện mật khẩu">
                            <svg class="icon-eye" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>
                            </svg>
                            <svg class="icon-eye-off" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:none;">
                                <path d="M9.88 9.88a3 3 0 1 0 4.24 4.24"/><path d="M10.73 5.08A10.43 10.43 0 0 1 12 5c7 0 10 7 10 7a13.16 13.16 0 0 1-1.67 2.68"/><path d="M6.61 6.61A13.526 13.526 0 0 0 2 12s3 7 10 7a9.74 9.74 0 0 0 5.39-1.61"/><line x1="2" y1="2" x2="22" y2="22"/>
                            </svg>
                        </button>
                    </div>
                    <span class="field-hint">Tối thiểu 6 ký tự, tối đa 72 ký tự</span>
                </div>

                <div class="form-field">
                    <label for="xacNhanMatKhauMoi">Nhập lại mật khẩu mới *</label>
                    <div class="pw-wrap">
                        <input type="password" id="xacNhanMatKhauMoi" name="xacNhanMatKhauMoi" minlength="6" maxlength="72" placeholder="Nhập lại đúng mật khẩu mới" autocomplete="new-password" required>
                        <button type="button" class="pw-toggle" onclick="togglePw('xacNhanMatKhauMoi', this)" aria-label="Hiện mật khẩu nhập lại">
                            <svg class="icon-eye" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>
                            </svg>
                            <svg class="icon-eye-off" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:none;">
                                <path d="M9.88 9.88a3 3 0 1 0 4.24 4.24"/><path d="M10.73 5.08A10.43 10.43 0 0 1 12 5c7 0 10 7 10 7a13.16 13.16 0 0 1-1.67 2.68"/><path d="M6.61 6.61A13.526 13.526 0 0 0 2 12s3 7 10 7a9.74 9.74 0 0 0 5.39-1.61"/><line x1="2" y1="2" x2="22" y2="22"/>
                            </svg>
                        </button>
                    </div>
                    <span id="resetMatchHint" class="field-hint">Nhập lại để xác nhận</span>
                </div>
            </div>

            <div class="ynwa-modal__foot">
                <button type="button" id="btnHuyResetPW" class="btn-outline-ynwa btn-lg" onclick="closeResetModal()">Hủy</button>
                <button type="submit" id="btnLuuResetPW" class="btn-primary-ynwa">Cập nhật mật khẩu</button>
            </div>
        </form>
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

    /* --- Modal Khóa / Mở khóa tài khoản --- */
    var formCanXuLyTTNV = null;
    var nutMoModalTTNV = null;
    var dangGuiTTNV = false;
    var nhanDangXuLyTTNV = 'Đang xử lý...';

    function moModalTrangThaiNV(btn) {
        nutMoModalTTNV = btn;
        formCanXuLyTTNV = btn.closest('form');
        dangGuiTTNV = false;

        var mode = btn.dataset.mode || 'khoa';
        var id = btn.dataset.id || '';
        var ten = btn.dataset.ten || '-';
        var user = btn.dataset.user || '';
        var sdt = btn.dataset.sdt || '';
        var chucVu = btn.dataset.chucVu || '';

        document.getElementById('modalTTNVTen').textContent = ten;
        var meta = ['Mã #NV' + id];
        if (user) meta.push('Tài khoản: ' + user);
        if (chucVu) meta.push(chucVu);
        if (sdt) meta.push('SĐT: ' + sdt);
        document.getElementById('modalTTNVMeta').textContent = meta.join(' • ');

        var iconWrap = document.getElementById('modalTTNVIcon');
        var iconLock = document.getElementById('iconNVLock');
        var iconUnlock = document.getElementById('iconNVUnlock');
        var title = document.getElementById('modalTTNVTitle');
        var sub = document.getElementById('modalTTNVSub');
        var badge = document.getElementById('modalTTNVBadge');
        var note = document.getElementById('modalTTNVGhiChu');
        var btnOk = document.getElementById('btnXacNhanTTNV');
        var btnHuy = document.getElementById('btnHuyTTNV');

        btnOk.disabled = false;
        btnHuy.disabled = false;

        if (mode === 'mokhoa') {
            iconWrap.className = 'ynwa-modal__icon ynwa-modal__icon--success';
            iconLock.style.display = 'none';
            iconUnlock.style.display = '';
            title.textContent = 'Xác nhận mở khóa tài khoản';
            sub.textContent = 'Cho phép nhân viên đăng nhập và làm việc trở lại.';
            badge.className = 'status-pill st-locked';
            badge.textContent = 'Đã khóa';
            note.className = 'ynwa-modal__note ynwa-modal__note--ok';
            note.textContent = 'Tài khoản sẽ chuyển sang trạng thái Hoạt động và có thể đăng nhập hệ thống ngay sau khi xác nhận.';
            btnOk.className = 'btn-success-solid-ynwa';
            btnOk.textContent = 'Xác nhận mở khóa';
            nhanDangXuLyTTNV = 'Đang mở khóa...';
        } else {
            iconWrap.className = 'ynwa-modal__icon';
            iconLock.style.display = '';
            iconUnlock.style.display = 'none';
            title.textContent = 'Xác nhận khóa tài khoản';
            sub.textContent = 'Kiểm tra kỹ thông tin nhân viên trước khi tiếp tục.';
            badge.className = 'status-pill st-active';
            badge.textContent = 'Hoạt động';
            note.className = 'ynwa-modal__note';
            note.textContent = 'Tài khoản này sẽ bị tạm khóa và không thể đăng nhập vào hệ thống cho đến khi được mở khóa lại.';
            btnOk.className = 'btn-danger-solid-ynwa';
            btnOk.textContent = 'Xác nhận khóa';
            nhanDangXuLyTTNV = 'Đang khóa...';
        }

        var modal = document.getElementById('modalTrangThaiNV');
        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        btnHuy.focus();
    }

    function dongModalTrangThaiNV() {
        if (dangGuiTTNV) return;
        var modal = document.getElementById('modalTrangThaiNV');
        if (!modal) return;
        modal.classList.remove('is-open');
        modal.setAttribute('aria-hidden', 'true');
        var nutCu = nutMoModalTTNV;
        formCanXuLyTTNV = null;
        nutMoModalTTNV = null;
        if (nutCu) nutCu.focus();
    }

    function xacNhanTrangThaiNV() {
        if (!formCanXuLyTTNV || dangGuiTTNV) return;
        dangGuiTTNV = true;
        var btnOk = document.getElementById('btnXacNhanTTNV');
        var btnHuy = document.getElementById('btnHuyTTNV');
        btnOk.disabled = true;
        btnHuy.disabled = true;
        btnOk.textContent = nhanDangXuLyTTNV;
        formCanXuLyTTNV.submit();
    }

    document.getElementById('modalTrangThaiNV').addEventListener('click', function (e) {
        if (e.target === this) dongModalTrangThaiNV();
    });

    /* --- Modal Đặt lại mật khẩu --- */
    var nutMoModalReset = null;
    var dangGuiReset = false;

    function togglePw(id, btn) {
        var inp = document.getElementById(id);
        if (!inp) return;
        var isHidden = inp.type === 'password';
        inp.type = isHidden ? 'text' : 'password';
        btn.style.color = isHidden ? 'var(--sand-600)' : 'var(--text-muted)';
        btn.setAttribute('aria-label', isHidden ? 'Ẩn mật khẩu' : 'Hiện mật khẩu');
        var eye = btn.querySelector('.icon-eye');
        var eyeOff = btn.querySelector('.icon-eye-off');
        if (eye && eyeOff) {
            eye.style.display = isHidden ? 'none' : 'block';
            eyeOff.style.display = isHidden ? 'block' : 'none';
        }
    }

    function resetPwVisibility(id) {
        var inp = document.getElementById(id);
        if (!inp) return;
        inp.type = 'password';
        var wrap = inp.parentElement;
        if (!wrap) return;
        var btn = wrap.querySelector('.pw-toggle');
        if (btn) {
            btn.style.color = 'var(--text-muted)';
            btn.setAttribute('aria-label', 'Hiện mật khẩu');
            var eye = btn.querySelector('.icon-eye');
            var eyeOff = btn.querySelector('.icon-eye-off');
            if (eye && eyeOff) {
                eye.style.display = 'block';
                eyeOff.style.display = 'none';
            }
        }
    }

    function openResetModal(btn) {
        nutMoModalReset = btn;
        dangGuiReset = false;

        var modal = document.getElementById('resetPwModal');
        var idInp = document.getElementById('resetStaffId');
        var nameEl = document.getElementById('resetStaffName');
        var userEl = document.getElementById('resetStaffUser');
        var pw = document.getElementById('matKhauMoi');
        var cpw = document.getElementById('xacNhanMatKhauMoi');
        var hint = document.getElementById('resetMatchHint');
        var btnOk = document.getElementById('btnLuuResetPW');
        var btnHuy = document.getElementById('btnHuyResetPW');

        idInp.value = btn.dataset.id || '';
        nameEl.textContent = btn.dataset.ten || '';
        userEl.textContent = btn.dataset.user || '';

        pw.value = '';
        cpw.value = '';
        cpw.classList.remove('is-invalid', 'is-valid');
        cpw.setCustomValidity('');
        hint.className = 'field-hint';
        hint.textContent = 'Nhập lại để xác nhận';
        btnOk.disabled = false;
        btnHuy.disabled = false;
        btnOk.textContent = 'Cập nhật mật khẩu';
        resetPwVisibility('matKhauMoi');
        resetPwVisibility('xacNhanMatKhauMoi');

        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        setTimeout(function () { pw.focus(); }, 60);
    }

    function closeResetModal() {
        if (dangGuiReset) return;
        var modal = document.getElementById('resetPwModal');
        if (!modal) return;
        modal.classList.remove('is-open');
        modal.setAttribute('aria-hidden', 'true');
        resetPwVisibility('matKhauMoi');
        resetPwVisibility('xacNhanMatKhauMoi');
        var nutCu = nutMoModalReset;
        nutMoModalReset = null;
        if (nutCu) nutCu.focus();
    }

    (function () {
        var modal = document.getElementById('resetPwModal');
        var form = document.getElementById('resetPwForm');
        var pw = document.getElementById('matKhauMoi');
        var cpw = document.getElementById('xacNhanMatKhauMoi');
        var hint = document.getElementById('resetMatchHint');
        var btnOk = document.getElementById('btnLuuResetPW');
        var btnHuy = document.getElementById('btnHuyResetPW');
        if (!modal || !form || !pw || !cpw || !hint) return;

        modal.addEventListener('click', function (e) {
            if (e.target === modal) closeResetModal();
        });

        function checkResetMatch() {
            if (cpw.value.length === 0) {
                cpw.classList.remove('is-invalid', 'is-valid');
                cpw.setCustomValidity('');
                hint.className = 'field-hint';
                hint.textContent = 'Nhập lại để xác nhận';
                return true;
            }
            if (cpw.value !== pw.value) {
                cpw.classList.remove('is-valid');
                cpw.classList.add('is-invalid');
                cpw.setCustomValidity('Mật khẩu nhập lại chưa khớp');
                hint.className = 'field-hint is-err';
                hint.textContent = 'Mật khẩu nhập lại chưa khớp';
                return false;
            }
            cpw.classList.remove('is-invalid');
            cpw.classList.add('is-valid');
            cpw.setCustomValidity('');
            hint.className = 'field-hint is-ok';
            hint.textContent = 'Mật khẩu khớp';
            return true;
        }

        pw.addEventListener('input', checkResetMatch);
        cpw.addEventListener('input', checkResetMatch);
        form.addEventListener('submit', function (e) {
            if (!checkResetMatch()) {
                e.preventDefault();
                cpw.reportValidity();
                cpw.focus();
                return;
            }
            if (dangGuiReset) {
                e.preventDefault();
                return;
            }
            dangGuiReset = true;
            if (btnOk) {
                btnOk.disabled = true;
                btnOk.textContent = 'Đang cập nhật...';
            }
            if (btnHuy) btnHuy.disabled = true;
        });
    })();

    document.addEventListener('keydown', function (e) {
        if (e.key !== 'Escape') return;
        var modalTT = document.getElementById('modalTrangThaiNV');
        if (modalTT && modalTT.classList.contains('is-open')) {
            dongModalTrangThaiNV();
            return;
        }
        var modalPW = document.getElementById('resetPwModal');
        if (modalPW && modalPW.classList.contains('is-open')) {
            closeResetModal();
        }
    });
</script>
</body>
</html>
