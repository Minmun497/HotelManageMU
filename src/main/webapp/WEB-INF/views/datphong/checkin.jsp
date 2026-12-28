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
            height: 36px;
            padding: 0 14px;
            margin-left: 0;
            border-radius: 9px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: #FFFFFF;
            color: var(--espresso-800, #2E2219);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13px;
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
        .btn-row-sm {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            font-size: 12.5px;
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
            text-decoration: none;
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
        .btn-dark-ynwa:hover {
            background: var(--espresso-900, #1F1712);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(26, 19, 14, 0.2);
        }
        .btn-checkin-ynwa {
            height: 32px;
            padding: 0 12px;
            margin-left: 0;
            border-radius: 8px;
            border: 1px solid #15803D;
            background: #16A34A;
            color: #FFFFFF;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 12.5px;
            font-weight: 700;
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
        .btn-checkin-ynwa:hover:not(:disabled) {
            background: #15803D;
            transform: none;
            box-shadow: none;
        }
        .btn-checkin-ynwa:disabled {
            opacity: 0.65;
            cursor: not-allowed;
        }
        .btn-checkout-ynwa {
            height: 32px;
            padding: 0 12px;
            margin-left: 0;
            border-radius: 8px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500, #B68D65) 0%, var(--sand-600, #8F6844) 100%);
            color: #FFFFFF;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 12.5px;
            font-weight: 700;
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
        .btn-checkout-ynwa:hover {
            background: var(--espresso-800, #2E2219);
            transform: none;
            box-shadow: none;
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
        .btn-modal-lg {
            height: 38px;
            padding: 0 18px;
            border-radius: 10px;
            font-size: 13.5px;
        }
        .btn-checkin-ynwa.btn-modal-lg {
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.24);
        }
        .btn-checkin-ynwa.btn-modal-lg:hover:not(:disabled) {
            transform: translateY(-1px);
        }
        .btn-alert-action {
            height: 34px;
            padding: 0 14px;
            border-radius: 9px;
            font-size: 12.5px;
            flex-shrink: 0;
        }

        /* Alert nâng cấp đồng bộ dichvu.jsp, khachhang.jsp & datphong.jsp */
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
        .ynwa-alert--with-action {
            align-items: center;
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
        .ynwa-alert--with-action .ynwa-alert__icon {
            margin-top: 0;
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
        .ynwa-alert__actions {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-shrink: 0;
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

        /* Modal xác nhận dùng chung */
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
            max-width: 484px;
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
        .ynwa-modal__icon--success {
            background: #DCFCE7;
            color: #15803D;
        }
        .ynwa-modal__icon--primary {
            background: var(--sand-100, #F4EDE4);
            color: var(--sand-600, #8F6844);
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
            font-variant-numeric: tabular-nums;
            word-break: break-word;
        }
        .ynwa-modal__target-chip {
            display: inline-flex;
            align-items: center;
            margin-top: 6px;
            padding: 2px 9px;
            border-radius: 6px;
            background: #FFFFFF;
            border: 1px solid var(--sand-200, #EADBCB);
            font-size: 12px;
            font-weight: 700;
            color: var(--espresso-800, #2E2219);
            font-variant-numeric: tabular-nums;
        }
        .ynwa-modal__badges {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 4px;
            flex-shrink: 0;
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
        .ynwa-modal__note--info {
            background: var(--info-bg, #E8F1FD);
            color: var(--info-text, #1D4ED8);
            border-color: #C5DCFA;
        }
        .ynwa-modal__note--ok {
            background: #F2FBF5;
            color: #166534;
            border-color: #BCE5CA;
        }
        .ynwa-modal__check {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            margin-top: 12px;
            padding: 11px 13px;
            border-radius: 10px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: var(--sand-50, #FAF7F2);
            cursor: pointer;
            transition: border-color 0.16s ease, background 0.16s ease;
        }
        .ynwa-modal__check:hover {
            border-color: var(--sand-400, #C9A58E);
            background: #F7F1E8;
        }
        .ynwa-modal__check input[type="checkbox"] {
            width: 17px;
            height: 17px;
            margin: 2px 0 0;
            accent-color: #8F6844;
            flex-shrink: 0;
            cursor: pointer;
        }
        .ynwa-modal__check-text {
            display: flex;
            flex-direction: column;
            gap: 2px;
            font-size: 12.5px;
            line-height: 1.4;
            color: var(--text-muted, #76695E);
        }
        .ynwa-modal__check-text strong {
            font-size: 13px;
            color: var(--espresso-900, #1F1712);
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

        @media (max-width: 680px) {
            .ynwa-alert--with-action {
                flex-wrap: wrap;
            }
            .ynwa-alert__actions {
                width: 100%;
                justify-content: flex-end;
                flex-wrap: wrap;
            }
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

            <% if (flashLoi != null && !flashLoi.trim().isEmpty()) { %>
                <div id="hopCanhBaoLoi" class="ynwa-alert alert-box--error" role="alert">
                    <span class="ynwa-alert__icon" aria-hidden="true">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                    </span>
                    <div class="ynwa-alert__body">
                        <div class="ynwa-alert__title">Không thể thực hiện thao tác</div>
                        <div class="ynwa-alert__text"><%= flashLoi %></div>
                    </div>
                    <button type="button" class="ynwa-alert__close" aria-label="Đóng thông báo" onclick="dongCanhBao('hopCanhBaoLoi')">&times;</button>
                </div>
            <% } %>
            <% if (flashOk != null && !flashOk.trim().isEmpty()) { %>
                <div id="hopCanhBaoOk" class="ynwa-alert alert-box--success <%= flashHoaDonDpId != null ? "ynwa-alert--with-action" : "" %>"
                     role="status" <%= flashHoaDonDpId != null ? "data-sticky=\"true\"" : "" %>>
                    <span class="ynwa-alert__icon" aria-hidden="true">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
                    </span>
                    <div class="ynwa-alert__body">
                        <div class="ynwa-alert__title">Thành công</div>
                        <div class="ynwa-alert__text"><%= flashOk %></div>
                    </div>
                    <div class="ynwa-alert__actions">
                        <% if (flashHoaDonDpId != null) { %>
                            <a href="<%= prefix %>/kiemke?datPhongId=<%= flashHoaDonDpId %>" class="btn-outline-ynwa btn-alert-action">Kiểm tra thiết bị</a>
                            <a href="<%= prefix %>/hoadon?datPhongId=<%= flashHoaDonDpId %>" class="btn-primary-ynwa btn-alert-action">Thanh toán hoá đơn ngay &rarr;</a>
                        <% } %>
                        <button type="button" class="ynwa-alert__close" aria-label="Đóng thông báo" onclick="dongCanhBao('hopCanhBaoOk')">&times;</button>
                    </div>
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
                                        <c:set var="coCoc" value="${b.tienCoc != null && b.tienCoc > 0}"/>
                                        <c:set var="tienCocFmt" value="0"/>
                                        <c:if test="${b.tienCoc != null}">
                                            <fmt:formatNumber value="${b.tienCoc}" pattern="#,##0" var="tienCocFmt"/>
                                        </c:if>
                                        <c:choose>
                                            <c:when test="${b.quaHan}">
                                                <c:set var="ciBadgeLabel" value="Trễ ngày nhận"/>
                                                <c:set var="ciBadgeClass" value="status-pill st-late"/>
                                            </c:when>
                                            <c:when test="${b.chuaDenNgay}">
                                                <c:set var="ciBadgeLabel" value="Chưa đến ngày"/>
                                                <c:set var="ciBadgeClass" value="status-pill st-due"/>
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="ciBadgeLabel" value="Đúng lịch hôm nay"/>
                                                <c:set var="ciBadgeClass" value="status-pill st-ok"/>
                                            </c:otherwise>
                                        </c:choose>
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
                                            <td class="num-col"><strong>${tienCocFmt} đ</strong></td>
                                            <td>
                                                <span class="${ciBadgeClass}">${ciBadgeLabel}</span>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <c:if test="${b.denNgayNhan}">
                                                        <form action="${base}" method="post" style="display:inline;">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="checkin">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="button" class="btn-checkin-ynwa"
                                                                    data-mode="checkin"
                                                                    data-id="${b.id}"
                                                                    data-ho-ten="<c:out value='${b.hoTen}'/>"
                                                                    data-sdt="<c:out value='${b.sdt}'/>"
                                                                    data-cccd="<c:out value='${b.cccd}'/>"
                                                                    data-so-phong="<c:out value='${b.soPhong}'/>"
                                                                    data-ngay-den="<c:out value='${b.ngayDenHienThi}'/>"
                                                                    data-ngay-di="<c:out value='${b.ngayDiHienThi}'/>"
                                                                    data-chip="Tiền cọc: ${tienCocFmt} đ"
                                                                    data-co-tien="${coCoc}"
                                                                    data-tien-fmt="${tienCocFmt} đ"
                                                                    data-phong-san-sang="${b.phongSanSang}"
                                                                    data-tt-label="${ciBadgeLabel}"
                                                                    data-tt-class="${ciBadgeClass}"
                                                                    onclick="moModalCI(this)">Check-in</button>
                                                        </form>
                                                    </c:if>
                                                    <form action="${base}" method="post" style="display:inline;">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="huy">
                                                        <input type="hidden" name="id" value="${b.id}">
                                                        <button type="button" class="btn-danger-ynwa"
                                                                data-mode="huy"
                                                                data-id="${b.id}"
                                                                data-ho-ten="<c:out value='${b.hoTen}'/>"
                                                                data-sdt="<c:out value='${b.sdt}'/>"
                                                                data-cccd="<c:out value='${b.cccd}'/>"
                                                                data-so-phong="<c:out value='${b.soPhong}'/>"
                                                                data-ngay-den="<c:out value='${b.ngayDenHienThi}'/>"
                                                                data-ngay-di="<c:out value='${b.ngayDiHienThi}'/>"
                                                                data-chip="Tiền cọc: ${tienCocFmt} đ"
                                                                data-co-tien="${coCoc}"
                                                                data-tien-fmt="${tienCocFmt} đ"
                                                                data-phong-san-sang="${b.phongSanSang}"
                                                                data-tt-label="${ciBadgeLabel}"
                                                                data-tt-class="${ciBadgeClass}"
                                                                onclick="moModalCI(this)">Huỷ</button>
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
                                        <c:set var="coDichVu" value="${b.tienDichVu != null && b.tienDichVu > 0}"/>
                                        <c:set var="tienDvFmt" value="0"/>
                                        <c:if test="${b.tienDichVu != null}">
                                            <fmt:formatNumber value="${b.tienDichVu}" pattern="#,##0" var="tienDvFmt"/>
                                        </c:if>
                                        <c:choose>
                                            <c:when test="${b.quaHanTra}">
                                                <c:set var="coBadgeLabel" value="Quá hạn trả phòng"/>
                                                <c:set var="coBadgeClass" value="status-pill st-late"/>
                                            </c:when>
                                            <c:when test="${b.denHanTra}">
                                                <c:set var="coBadgeLabel" value="Trả phòng hôm nay"/>
                                                <c:set var="coBadgeClass" value="status-pill st-due"/>
                                            </c:when>
                                            <c:otherwise>
                                                <c:set var="coBadgeLabel" value="Đang lưu trú"/>
                                                <c:set var="coBadgeClass" value="status-pill st-ok"/>
                                            </c:otherwise>
                                        </c:choose>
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
                                            <td class="num-col"><strong>${tienDvFmt} đ</strong></td>
                                            <td>
                                                <span class="${coBadgeClass}">${coBadgeLabel}</span>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <a href="<%= prefix %>/goidichvu?datPhongId=${b.id}" class="btn-dark-ynwa">+ Dịch vụ</a>
                                                    <a href="<%= prefix %>/kiemke?datPhongId=${b.id}" class="btn-outline-ynwa btn-row-sm" title="Kiểm tra tình trạng thiết bị phòng <c:out value='${b.soPhong}'/>">Kiểm kê</a>
                                                    <form action="${base}" method="post" style="display:inline;">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="checkout">
                                                        <input type="hidden" name="id" value="${b.id}">
                                                        <input type="hidden" name="kiemTraThietBi" value="0">
                                                        <button type="button" class="btn-checkout-ynwa"
                                                                data-mode="checkout"
                                                                data-id="${b.id}"
                                                                data-ho-ten="<c:out value='${b.hoTen}'/>"
                                                                data-sdt="<c:out value='${b.sdt}'/>"
                                                                data-so-phong="<c:out value='${b.soPhong}'/>"
                                                                data-ngay-den="<c:out value='${b.ngayDenHienThi}'/>"
                                                                data-ngay-di="<c:out value='${b.ngayDiHienThi}'/>"
                                                                data-chip="Dịch vụ đã gọi: ${tienDvFmt} đ"
                                                                data-co-tien="${coDichVu}"
                                                                data-tien-fmt="${tienDvFmt} đ"
                                                                data-qua-han-tra="${b.quaHanTra}"
                                                                data-tt-label="${coBadgeLabel}"
                                                                data-tt-class="${coBadgeClass}"
                                                                onclick="moModalCI(this)">Check-out</button>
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

<div id="modalXacNhanCI" class="ynwa-modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modalCITitle" aria-hidden="true">
    <div class="ynwa-modal">
        <div class="ynwa-modal__head">
            <span id="modalCIIcon" class="ynwa-modal__icon" aria-hidden="true">
                <svg id="iconCICheckIn" style="display:none;" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/></svg>
                <svg id="iconCICheckOut" style="display:none;" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                <svg id="iconCIDanger" style="display:none;" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
            </span>
            <div class="ynwa-modal__titles">
                <h4 id="modalCITitle">Xác nhận thao tác</h4>
                <p id="modalCISub">Kiểm tra kỹ thông tin khách và phòng trước khi tiếp tục.</p>
            </div>
            <button type="button" class="ynwa-modal__close" aria-label="Đóng" onclick="dongModalCI()">&times;</button>
        </div>

        <div class="ynwa-modal__body">
            <div class="ynwa-modal__target">
                <div style="min-width: 0;">
                    <div class="ynwa-modal__target-name" id="modalCITen">-</div>
                    <div class="ynwa-modal__target-meta" id="modalCIMeta">-</div>
                    <span class="ynwa-modal__target-chip" id="modalCIChip">-</span>
                </div>
                <div class="ynwa-modal__badges">
                    <span id="modalCIBadge" class="status-pill st-ok">-</span>
                    <span id="modalCIPhongBan" class="status-pill st-late st-inline" style="display:none;">Phòng chưa trống</span>
                </div>
            </div>
            <div id="modalCIGhiChu" class="ynwa-modal__note">-</div>
            <label id="modalCICheckThietBiWrap" class="ynwa-modal__check" style="display:none;" for="chkKiemTraThietBi">
                <input type="checkbox" id="chkKiemTraThietBi" checked onchange="capNhatTrangThaiCheckout()">
                <span class="ynwa-modal__check-text">
                    <strong>Kiểm tra thiết bị &amp; đền bù ngay sau Check-out</strong>
                    <span>Tự động mở trang Kiểm kê của phòng để ghi nhận tình trạng thiết bị (nếu hư hỏng) trước khi chốt hoá đơn.</span>
                </span>
            </label>
        </div>

        <div class="ynwa-modal__foot">
            <button type="button" id="btnHuyCI" class="btn-outline-ynwa btn-modal-lg" onclick="dongModalCI()">Hủy</button>
            <button type="button" id="btnXacNhanCI" class="btn-primary-ynwa btn-modal-lg" onclick="xacNhanCI()">Xác nhận</button>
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
        if (okBanner && okBanner.dataset.sticky !== 'true') {
            setTimeout(function () { dongCanhBao('hopCanhBaoOk'); }, 5000);
        }
    })();

    var formCanXuLyCI = null;
    var nutMoModalCI = null;
    var dangGuiCI = false;
    var nhanDangXuLyCI = 'Đang xử lý...';

    function capNhatTrangThaiCheckout() {
        var chk = document.getElementById('chkKiemTraThietBi');
        var btnOk = document.getElementById('btnXacNhanCI');
        if (!chk || !formCanXuLyCI || !btnOk) return;
        var inputKt = formCanXuLyCI.querySelector('input[name="kiemTraThietBi"]');
        if (inputKt) {
            inputKt.value = chk.checked ? '1' : '0';
        }
        if (chk.checked) {
            btnOk.textContent = 'Check-out & Kiểm kê';
            nhanDangXuLyCI = 'Đang chuyển kiểm kê...';
        } else {
            btnOk.textContent = 'Xác nhận Check-out';
            nhanDangXuLyCI = 'Đang check-out...';
        }
    }

    function moModalCI(btn) {
        nutMoModalCI = btn;
        formCanXuLyCI = btn.closest('form');
        dangGuiCI = false;

        var mode = btn.dataset.mode || '';
        var id = btn.dataset.id || '';
        var hoTen = btn.dataset.hoTen || '-';
        var sdt = btn.dataset.sdt || '';
        var cccd = btn.dataset.cccd || '';
        var soPhong = btn.dataset.soPhong || '-';
        var ngayDen = btn.dataset.ngayDen || '-';
        var ngayDi = btn.dataset.ngayDi || '-';
        var chip = btn.dataset.chip || '';
        var coTien = btn.dataset.coTien === 'true';
        var tienFmt = btn.dataset.tienFmt || '0 đ';
        var phongSanSang = btn.dataset.phongSanSang !== 'false';
        var quaHanTra = btn.dataset.quaHanTra === 'true';
        var ttLabel = btn.dataset.ttLabel || '';
        var ttClass = btn.dataset.ttClass || 'status-pill st-ok';

        document.getElementById('modalCITen').textContent = 'Đơn #' + id + ' — ' + hoTen;

        var metaParts = ['Phòng ' + soPhong, ngayDen + ' → ' + ngayDi];
        if (cccd) metaParts.push('CCCD: ' + cccd);
        else if (sdt) metaParts.push('SĐT: ' + sdt);
        document.getElementById('modalCIMeta').textContent = metaParts.join(' • ');

        document.getElementById('modalCIChip').textContent = chip;

        var badge = document.getElementById('modalCIBadge');
        badge.className = ttClass;
        badge.textContent = ttLabel;

        var phongBanEl = document.getElementById('modalCIPhongBan');
        phongBanEl.style.display = (mode !== 'checkout' && !phongSanSang) ? 'inline-flex' : 'none';

        var iconWrap = document.getElementById('modalCIIcon');
        var iconIn = document.getElementById('iconCICheckIn');
        var iconOut = document.getElementById('iconCICheckOut');
        var iconDanger = document.getElementById('iconCIDanger');
        var title = document.getElementById('modalCITitle');
        var sub = document.getElementById('modalCISub');
        var note = document.getElementById('modalCIGhiChu');
        var checkWrap = document.getElementById('modalCICheckThietBiWrap');
        var chk = document.getElementById('chkKiemTraThietBi');
        var btnOk = document.getElementById('btnXacNhanCI');
        var btnHuy = document.getElementById('btnHuyCI');

        btnOk.disabled = false;
        btnHuy.disabled = false;
        chk.disabled = false;
        iconIn.style.display = 'none';
        iconOut.style.display = 'none';
        iconDanger.style.display = 'none';
        checkWrap.style.display = 'none';

        if (mode === 'checkin') {
            iconWrap.className = 'ynwa-modal__icon ynwa-modal__icon--success';
            iconIn.style.display = '';
            title.textContent = 'Xác nhận Check-in';
            sub.textContent = 'Bàn giao phòng và bắt đầu thời gian lưu trú.';
            if (!phongSanSang) {
                note.className = 'ynwa-modal__note ynwa-modal__note--warn';
                note.textContent = 'Phòng ' + soPhong + ' hiện chưa ở trạng thái trống. Vui lòng kiểm tra tình trạng phòng trước khi xác nhận bàn giao cho khách.';
            } else {
                note.className = 'ynwa-modal__note ynwa-modal__note--ok';
                note.textContent = 'Khách ' + hoTen + ' sẽ được nhận phòng ' + soPhong + ' và chuyển sang danh sách đang lưu trú.';
            }
            btnOk.className = 'btn-checkin-ynwa btn-modal-lg';
            btnOk.textContent = 'Xác nhận Check-in';
            nhanDangXuLyCI = 'Đang check-in...';
        } else if (mode === 'checkout') {
            iconWrap.className = 'ynwa-modal__icon ynwa-modal__icon--primary';
            iconOut.style.display = '';
            title.textContent = 'Xác nhận Check-out';
            sub.textContent = 'Trả phòng, kiểm tra thiết bị và lập hoá đơn thanh toán.';
            if (quaHanTra) {
                note.className = 'ynwa-modal__note ynwa-modal__note--warn';
                note.textContent = 'Đơn đang quá hạn trả phòng. Sau khi xác nhận, phòng ' + soPhong + ' sẽ được trả' + (coTien ? ' (gồm ' + tienFmt + ' dịch vụ đã gọi)' : '') + ' — vui lòng kiểm tra phụ thu trả muộn nếu có.';
            } else {
                note.className = 'ynwa-modal__note ynwa-modal__note--info';
                note.textContent = 'Xác nhận Check-out phòng ' + soPhong + (coTien ? ' (đã ghi nhận ' + tienFmt + ' dịch vụ)' : '') + '.';
            }
            btnOk.className = 'btn-primary-ynwa btn-modal-lg';
            checkWrap.style.display = 'flex';
            chk.checked = true;
            capNhatTrangThaiCheckout();
        } else {
            iconWrap.className = 'ynwa-modal__icon';
            iconDanger.style.display = '';
            title.textContent = 'Xác nhận huỷ đặt phòng';
            sub.textContent = 'Kiểm tra kỹ tiền cọc và thông tin đơn trước khi huỷ.';
            if (coTien) {
                note.className = 'ynwa-modal__note ynwa-modal__note--warn';
                note.textContent = 'Đơn #' + id + ' có tiền cọc ' + tienFmt + ' — lưu ý xử lý hoàn cọc cho khách theo quy định. Thao tác không thể hoàn tác.';
            } else {
                note.className = 'ynwa-modal__note';
                note.textContent = 'Đơn đặt phòng #' + id + ' sẽ chuyển sang trạng thái Đã huỷ và giải phóng lịch phòng. Thao tác không thể hoàn tác.';
            }
            btnOk.className = 'btn-danger-solid-ynwa';
            btnOk.textContent = 'Xác nhận huỷ đơn';
            nhanDangXuLyCI = 'Đang huỷ...';
        }

        var modal = document.getElementById('modalXacNhanCI');
        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        btnHuy.focus();
    }

    function dongModalCI() {
        if (dangGuiCI) return;
        var modal = document.getElementById('modalXacNhanCI');
        if (!modal) return;
        modal.classList.remove('is-open');
        modal.setAttribute('aria-hidden', 'true');
        var nutCu = nutMoModalCI;
        formCanXuLyCI = null;
        nutMoModalCI = null;
        if (nutCu) nutCu.focus();
    }

    function xacNhanCI() {
        if (!formCanXuLyCI || dangGuiCI) return;
        var chk = document.getElementById('chkKiemTraThietBi');
        var inputKt = formCanXuLyCI.querySelector('input[name="kiemTraThietBi"]');
        if (chk && inputKt) {
            inputKt.value = chk.checked ? '1' : '0';
            chk.disabled = true;
        }
        dangGuiCI = true;
        var btnOk = document.getElementById('btnXacNhanCI');
        var btnHuy = document.getElementById('btnHuyCI');
        btnOk.disabled = true;
        btnHuy.disabled = true;
        btnOk.textContent = nhanDangXuLyCI;
        formCanXuLyCI.submit();
    }

    document.getElementById('modalXacNhanCI').addEventListener('click', function (e) {
        if (e.target === this) dongModalCI();
    });

    document.addEventListener('keydown', function (e) {
        var modal = document.getElementById('modalXacNhanCI');
        if (e.key === 'Escape' && modal && modal.classList.contains('is-open')) {
            dongModalCI();
        }
    });
</script>
</body>
</html>
