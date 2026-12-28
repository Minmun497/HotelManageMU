<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null)
            ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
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

        .btn-dark-ynwa,
        a.btn-dark-ynwa,
        button.btn-dark-ynwa {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 38px;
            padding: 0 16px;
            margin-left: 0;
            border-radius: 10px;
            border: none;
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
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
        .btn-dark-ynwa:hover,
        a.btn-dark-ynwa:hover,
        button.btn-dark-ynwa:hover {
            background: var(--espresso-950, #16100C);
            color: #FFFFFF;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(22, 16, 12, 0.2);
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

        /* Alerts */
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
        .kpi-card--info { border-top-color: #2563EB; }
        .kpi-card--warn { border-top-color: #D97706; }
        .kpi-card--ok { border-top-color: #16A34A; }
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
        .kpi-icon--info { background: var(--info-bg, #E8F1FD); color: var(--info-text, #1D4ED8); }
        .kpi-icon--warn { background: var(--warn-bg, #FEF5DC); color: var(--warn-text, #92400E); }
        .kpi-icon--ok { background: var(--ok-bg, #E6F6EC); color: var(--ok-text, #166534); }
        .kpi-icon--gold { background: var(--sand-100, #F4EDE4); color: var(--sand-600, #8F6844); }

        .kpi-num {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: clamp(22px, 1.8vw, 28px);
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            letter-spacing: -0.025em;
            line-height: 1.15;
            font-variant-numeric: tabular-nums;
        }

        /* Bộ lọc */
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
            flex: 1 1 300px;
            max-width: 420px;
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

        /* Header panel */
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
        .date-cell {
            white-space: nowrap;
            color: var(--text-body, #3A3028);
            font-variant-numeric: tabular-nums;
        }
        .sub-meta {
            display: block;
            font-size: 12px;
            color: var(--text-muted, #76695E);
            margin-top: 2px;
            font-weight: 400;
        }
        .sub-meta--ok {
            color: var(--ok-text, #166534);
            font-weight: 600;
        }
        .sub-meta--bad {
            color: var(--err-text, #B91C1C);
            font-weight: 600;
        }
        .discount-col {
            color: #B45309;
        }
        .denbu-col {
            color: var(--err-text, #B91C1C);
            font-weight: 600;
        }
        .due-col {
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
        }
        .refund-col {
            font-weight: 700;
            color: var(--info-text, #1D4ED8);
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

        /* Badge trạng thái đồng màu các trang trước */
        .status-stack {
            display: inline-flex;
            flex-direction: column;
            align-items: flex-start;
            gap: 3px;
        }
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
        .badge-wait { background: var(--warn-bg, #FEF5DC); color: var(--warn-text, #92400E); }
        .badge-bad { background: var(--err-bg, #FCEAEA); color: var(--err-text, #B91C1C); }
        .badge-ok::before,
        .badge-wait::before,
        .badge-bad::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
            display: inline-block;
            flex-shrink: 0;
        }

        /* Chế độ chi tiết hóa đơn */
        .invoice-top-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            padding-bottom: 16px;
            margin-bottom: 16px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
        }
        .invoice-title-group {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .invoice-title-group h3 {
            margin: 0;
            font-size: 21px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
        }
        .invoice-meta {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 12px;
        }
        .meta-tile {
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            padding: 12px 14px;
        }
        .meta-label {
            font-size: 11.5px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            color: var(--text-muted, #76695E);
            margin-bottom: 4px;
        }
        .meta-value {
            font-size: 14px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
            line-height: 1.35;
        }
        .empty-soft {
            padding: 16px 18px;
            border-radius: 10px;
            background: var(--sand-50, #FAF7F2);
            border: 1px dashed var(--sand-300, #DCC1AA);
            color: var(--text-muted, #76695E);
            font-size: 13.5px;
            margin: 0;
        }

        /* Tổng kết & Thanh toán */
        .summary-wrap {
            display: grid;
            grid-template-columns: minmax(320px, 1.15fr) minmax(300px, 1fr);
            gap: 20px;
            align-items: start;
        }
        .summary-wrap--single {
            grid-template-columns: minmax(320px, 560px);
        }
        .summary-box {
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 12px;
            overflow: hidden;
        }
        .summary-table {
            width: 100%;
            margin: 0;
        }
        .summary-table td {
            padding: 12px 16px;
        }
        .summary-table td:last-child {
            text-align: right;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .summary-table .grand-row td {
            background: var(--sand-100, #F4EDE4);
            border-top: 2px solid var(--sand-300, #DCC1AA);
            font-size: 15.5px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            padding: 14px 16px;
        }
        .summary-table .grand-row--refund td:last-child {
            color: var(--info-text, #1D4ED8);
        }

        .pay-stack {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }
        .pay-box {
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF7F2 100%);
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-left: 4px solid var(--sand-500, #B68D65);
            border-radius: 12px;
            padding: 16px 18px;
        }
        .pay-box--confirm {
            border-left-color: #16A34A;
        }
        .pay-box h4 {
            margin: 0 0 12px;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 14.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .inline-form {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .inline-form input[type="text"],
        .inline-form select {
            flex: 1 1 180px;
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
        .inline-form input[type="text"]:focus,
        .inline-form select:focus {
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }
        .inline-form select.is-invalid {
            border-color: #D46A54;
            background: #FFF6F4;
            box-shadow: 0 0 0 3px rgba(212, 106, 84, 0.16);
        }
        .inline-form select.is-shaking {
            animation: ynwaFieldShake 0.34s ease;
        }
        @keyframes ynwaFieldShake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-4px); }
            50% { transform: translateX(4px); }
            75% { transform: translateX(-2px); }
        }
        .pay-inline-error {
            display: none;
            align-items: center;
            gap: 7px;
            margin-top: 10px;
            padding: 8px 11px;
            border-radius: 9px;
            background: #FDF2F0;
            border: 1px solid #ECC0B8;
            color: #9A2E22;
            font-size: 12.5px;
            font-weight: 500;
            line-height: 1.4;
        }
        .pay-inline-error.is-visible {
            display: flex;
            animation: ynwaFadeSlide 0.22s cubic-bezier(0.22, 1, 0.36, 1);
        }
        @keyframes ynwaFadeSlide {
            from { opacity: 0; transform: translate3d(0, -4px, 0); }
            to { opacity: 1; transform: translate3d(0, 0, 0); }
        }

        .print-only-brand {
            display: none;
        }

        /* ============================================================
         * POPUP XÁC NHẬN CUSTOM (THAY confirm() CỦA TRÌNH DUYỆT)
         * ============================================================ */
        .ynwa-cfm-backdrop {
            position: fixed;
            inset: 0;
            z-index: 99990;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            background: rgba(20, 14, 10, 0.56);
            backdrop-filter: blur(5px);
            -webkit-backdrop-filter: blur(5px);
            opacity: 0;
            visibility: hidden;
            pointer-events: none;
            transition: opacity 0.22s ease, visibility 0.22s ease;
            font-family: var(--font-1, "Inter", -apple-system, BlinkMacSystemFont, sans-serif);
        }
        .ynwa-cfm-backdrop.is-open {
            opacity: 1;
            visibility: visible;
            pointer-events: auto;
        }
        .ynwa-cfm-dialog {
            position: relative;
            width: 100%;
            max-width: 424px;
            background: #FFFFFF;
            border: 1px solid rgba(182, 141, 101, 0.28);
            border-radius: 22px;
            padding: 28px 26px 24px;
            box-shadow:
                0 28px 64px rgba(20, 14, 10, 0.36),
                0 4px 16px rgba(20, 14, 10, 0.12);
            text-align: center;
            color: #231912;
            transform: translate3d(0, 14px, 0) scale(0.95);
            opacity: 0;
            transition:
                transform 0.28s cubic-bezier(0.22, 1, 0.36, 1),
                opacity 0.22s ease;
        }
        .ynwa-cfm-backdrop.is-open .ynwa-cfm-dialog {
            transform: translate3d(0, 0, 0) scale(1);
            opacity: 1;
        }
        button.ynwa-cfm-close {
            position: absolute;
            top: 14px;
            right: 14px;
            width: 32px;
            height: 32px;
            margin: 0;
            padding: 0;
            border: none;
            border-radius: 50%;
            background: transparent;
            color: #8C7B6E;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: none;
            transition: background 0.18s ease, color 0.18s ease;
        }
        button.ynwa-cfm-close:hover:not(:disabled) {
            background: #F4EDE4;
            color: #2B1F16;
        }
        button.ynwa-cfm-close:disabled {
            opacity: 0.45;
            cursor: not-allowed;
        }
        .ynwa-cfm-icon {
            width: 58px;
            height: 58px;
            border-radius: 50%;
            margin: 0 auto 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #E7F4EC;
            color: #1F6B48;
            box-shadow: 0 0 0 7px rgba(31, 107, 72, 0.08);
        }
        .ynwa-cfm-dialog.is-refund .ynwa-cfm-icon {
            background: #E8F1FD;
            color: #1D4ED8;
            box-shadow: 0 0 0 7px rgba(29, 78, 216, 0.08);
        }
        .ynwa-cfm-dialog.is-danger .ynwa-cfm-icon {
            background: #FCECE9;
            color: #B4382A;
            box-shadow: 0 0 0 7px rgba(180, 56, 42, 0.08);
        }
        .ynwa-cfm-dialog.is-warning .ynwa-cfm-icon {
            background: #F8EFE2;
            color: #8E6540;
            box-shadow: 0 0 0 7px rgba(142, 101, 64, 0.1);
        }
        h3.ynwa-cfm-title {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 20px;
            font-weight: 800;
            letter-spacing: -0.02em;
            line-height: 1.25;
            color: #231912;
            margin: 0 0 7px;
            padding: 0;
            border: none;
        }
        p.ynwa-cfm-message {
            font-size: 13.8px;
            line-height: 1.55;
            color: #6B5D52;
            margin: 0 0 18px;
        }
        .ynwa-cfm-summary {
            display: none;
            background: #F7F2EC;
            border: 1px solid #E5DACE;
            border-left: 3.5px solid #2A7150;
            border-radius: 13px;
            padding: 12px 15px;
            margin: 0 0 20px;
            text-align: left;
        }
        .ynwa-cfm-dialog.is-refund .ynwa-cfm-summary {
            border-left-color: #1D4ED8;
        }
        .ynwa-cfm-dialog.is-danger .ynwa-cfm-summary {
            border-left-color: #B4382A;
        }
        .ynwa-cfm-summary.is-visible {
            display: block;
        }
        .ynwa-cfm-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            font-size: 13px;
            color: #6B5D52;
            padding: 4px 0;
        }
        .ynwa-cfm-row strong {
            color: #231912;
            font-weight: 700;
            text-align: right;
        }
        .ynwa-cfm-row.is-total {
            margin-top: 6px;
            padding-top: 9px;
            border-top: 1px dashed #D8CABA;
            color: #231912;
            font-weight: 600;
        }
        .ynwa-cfm-row.is-total strong {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 15.5px;
            color: #1F6B48;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .ynwa-cfm-row.is-total.is-refund strong {
            color: #1D4ED8;
        }
        .ynwa-cfm-actions {
            display: grid;
            grid-template-columns: 1fr 1.28fr;
            gap: 10px;
        }
        button.ynwa-cfm-btn {
            height: 43px;
            margin: 0;
            padding: 0 16px;
            border-radius: 12px;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 13.5px;
            font-weight: 700;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            cursor: pointer;
            border: 1px solid transparent;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
            white-space: nowrap;
            box-shadow: none;
            transition: all 0.2s ease;
        }
        button.ynwa-cfm-btn:focus-visible {
            outline: 2px solid #B68D65;
            outline-offset: 2px;
        }
        button.ynwa-cfm-btn-cancel {
            background: #F4EDE4;
            border-color: #E2D6C8;
            color: #4A3B30;
        }
        button.ynwa-cfm-btn-cancel:hover:not(:disabled) {
            background: #EAE0D3;
            color: #231912;
        }
        button.ynwa-cfm-btn-ok {
            background: linear-gradient(135deg, #3A2A1E 0%, #1F1610 100%);
            color: #FFFFFF;
            box-shadow: 0 8px 20px rgba(31, 22, 16, 0.26);
        }
        button.ynwa-cfm-btn-ok:hover:not(:disabled) {
            background: linear-gradient(135deg, #4B3626 0%, #2B1F16 100%);
            transform: translateY(-1px);
            box-shadow: 0 10px 24px rgba(31, 22, 16, 0.34);
        }
        .ynwa-cfm-dialog.is-danger button.ynwa-cfm-btn-ok {
            background: linear-gradient(135deg, #C94536 0%, #9E2E22 100%);
            box-shadow: 0 8px 20px rgba(158, 46, 34, 0.26);
        }
        .ynwa-cfm-dialog.is-danger button.ynwa-cfm-btn-ok:hover:not(:disabled) {
            background: linear-gradient(135deg, #B4382A 0%, #86251B 100%);
        }
        button.ynwa-cfm-btn:disabled {
            opacity: 0.72;
            cursor: wait;
            transform: none;
        }

        /* Responsive */
        @media (max-width: 1120px) {
            .stats-kpi {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
            .invoice-meta {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }
        @media (max-width: 900px) {
            .summary-wrap,
            .summary-wrap--single {
                grid-template-columns: 1fr;
            }
        }
        @media (max-width: 600px) {
            .stats-kpi,
            .invoice-meta {
                grid-template-columns: 1fr;
            }
            .search-wrap {
                max-width: 100%;
                width: 100%;
            }
            .filter-group select {
                width: 100%;
            }
        }
        @media (max-width: 480px) {
            .ynwa-cfm-dialog {
                padding: 24px 20px 20px;
                border-radius: 18px;
            }
            .ynwa-cfm-actions {
                grid-template-columns: 1fr;
            }
            button.ynwa-cfm-btn-ok {
                order: -1;
            }
        }

        /* Chế độ in hóa đơn */
        @media print {
            .sidebar,
            .topbar,
            .no-print,
            .pay-stack,
            .pay-box,
            .ynwa-cfm-backdrop {
                display: none !important;
            }
            .app,
            .main,
            .content {
                display: block !important;
                width: 100% !important;
                margin: 0 !important;
                padding: 0 !important;
                background: #FFFFFF !important;
            }
            .panel {
                border: 1px solid #DDD !important;
                box-shadow: none !important;
                padding: 14px 16px !important;
                margin-bottom: 14px !important;
                break-inside: avoid;
                background: #FFFFFF !important;
            }
            .dash-hero {
                border-left: 1px solid #DDD !important;
            }
            .invoice-meta {
                grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
            }
            .summary-wrap {
                grid-template-columns: 1fr !important;
            }
            .print-only-brand {
                display: block !important;
                text-align: center;
                border-bottom: 2px solid #1F1712;
                padding-bottom: 12px;
                margin-bottom: 18px;
            }
            .print-only-brand h2 {
                margin: 0;
                font-size: 20px;
                letter-spacing: 0.06em;
                color: #1F1712;
            }
            .print-only-brand p {
                margin: 4px 0 0;
                font-size: 13px;
                font-weight: 600;
                color: #4A3525;
                letter-spacing: 0.08em;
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
            <h2>Hoá đơn và thanh toán</h2>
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
                <div class="alert-box--error no-print"><c:out value="${loi}"/></div>
            </c:if>
            <c:if test="${param.ok == '1'}">
                <div class="alert-box--ok no-print">Đã cập nhật hóa đơn thành công!</div>
            </c:if>

            <c:choose>
                <%-- ==================== CHẾ ĐỘ 1: DANH SÁCH HÓA ĐƠN ==================== --%>
                <c:when test="${hoaDon == null}">
                    <c:set var="tongSoHoaDon" value="${empty dsHoaDon ? 0 : dsHoaDon.size()}"/>

                    <div class="panel dash-hero">
                        <div class="toolbar">
                            <div>
                                <div class="pretitle">Tài chính &amp; thu ngân</div>
                                <h3>Quản lý hóa đơn &amp; thanh toán</h3>
                            </div>
                            <div class="dash-hero-actions">
                                <a href="${danhSachDatPhongUrl}" class="btn-outline-ynwa">
                                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                                    Xem danh sách đặt phòng
                                </a>
                            </div>
                        </div>
                    </div>

                    <div class="stats-kpi">
                        <div class="kpi-card kpi-card--info">
                            <div class="kpi-head">
                                <div class="kpi-label">Tổng số hóa đơn</div>
                                <span class="kpi-icon kpi-icon--info" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M4 2v20l3-2 3 2 2-2 2 2 3-2 3 2V2l-3 2-3-2-2 2-2-2-3 2z"/><line x1="8" y1="10" x2="16" y2="10"/><line x1="8" y1="14" x2="13" y2="14"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num">${tongSoHoaDon}</div>
                        </div>

                        <div class="kpi-card kpi-card--warn">
                            <div class="kpi-head">
                                <div class="kpi-label">Chưa thanh toán</div>
                                <span class="kpi-icon kpi-icon--warn" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><polyline points="12 7 12 12 15.5 14"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num">${soChuaThanhToan}</div>
                        </div>

                        <div class="kpi-card kpi-card--ok">
                            <div class="kpi-head">
                                <div class="kpi-label">Đã thanh toán</div>
                                <span class="kpi-icon kpi-icon--ok" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num">${soDaThanhToan}</div>
                        </div>

                        <div class="kpi-card kpi-card--gold">
                            <div class="kpi-head">
                                <div class="kpi-label">Doanh thu đã thu</div>
                                <span class="kpi-icon kpi-icon--gold" aria-hidden="true">
                                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
                                </span>
                            </div>
                            <div class="kpi-num"><fmt:formatNumber value="${tongDaThu}" pattern="#,##0"/> đ</div>
                        </div>
                    </div>

                    <div class="panel filter-panel">
                        <form action="${base}" method="get" class="filter-group">
                            <div class="search-wrap">
                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                                <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>"
                                       placeholder="Tìm mã HĐ, mã đặt phòng, tên khách, SĐT, phòng...">
                            </div>
                            <select name="trangThai">
                                <option value="">-- Tất cả trạng thái --</option>
                                <option value="CHUA_THANH_TOAN" ${trangThai == 'CHUA_THANH_TOAN' ? 'selected' : ''}>Chưa thanh toán</option>
                                <option value="DA_THANH_TOAN" ${trangThai == 'DA_THANH_TOAN' ? 'selected' : ''}>Đã thanh toán</option>
                            </select>
                            <button type="submit" class="btn-dark-ynwa">Tìm / Lọc</button>
                            <c:if test="${not empty tuKhoa || not empty trangThai}">
                                <a href="${base}" class="btn-outline-ynwa">Xóa lọc</a>
                            </c:if>
                        </form>
                    </div>

                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M4 2v20l3-2 3 2 2-2 2 2 3-2 3 2V2l-3 2-3-2-2 2-2-2-3 2z"/><line x1="8" y1="10" x2="16" y2="10"/><line x1="8" y1="14" x2="13" y2="14"/></svg>
                                </span>
                                <h3>Danh sách hóa đơn</h3>
                            </div>
                            <span class="count-chip">${tongSoHoaDon} hóa đơn</span>
                        </div>

                        <div class="table-responsive">
                            <table>
                                <thead>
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
                                        <th class="actions-col">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty dsHoaDon}">
                                            <tr><td colspan="11" class="empty">Chưa có hóa đơn nào phù hợp.</td></tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="h" items="${dsHoaDon}">
                                                <tr>
                                                    <td><strong>#${h.id}</strong></td>
                                                    <td style="white-space: nowrap;">#${h.datPhongId}</td>
                                                    <td>
                                                        <strong><c:out value="${h.tenKhach}"/></strong>
                                                        <c:if test="${not empty h.sdtKhach}">
                                                            <span class="sub-meta"><c:out value="${h.sdtKhach}"/></span>
                                                        </c:if>
                                                    </td>
                                                    <td><span class="room-code"><c:out value="${h.soPhong}"/></span></td>
                                                    <td class="num-col">
                                                        <fmt:formatNumber value="${h.tongHienThi}" pattern="#,##0"/> đ
                                                        <c:if test="${h.tienDenBu > 0}">
                                                            <span class="sub-meta sub-meta--bad">Gồm đền bù <fmt:formatNumber value="${h.tienDenBu}" pattern="#,##0"/> đ</span>
                                                        </c:if>
                                                    </td>
                                                    <td class="num-col discount-col"><fmt:formatNumber value="${h.giamGia}" pattern="#,##0"/> đ</td>
                                                    <td class="num-col"><fmt:formatNumber value="${h.tienCoc}" pattern="#,##0"/> đ</td>
                                                    <td class="num-col">
                                                        <c:choose>
                                                            <c:when test="${h.khachCanTra >= 0}">
                                                                <span class="due-col"><fmt:formatNumber value="${h.khachCanTra}" pattern="#,##0"/> đ</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="refund-col">Hoàn <fmt:formatNumber value="${-h.khachCanTra}" pattern="#,##0"/> đ</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="date-cell"><c:out value="${h.ngayTaoHienThi}"/></td>
                                                    <td>
                                                        <div class="status-stack">
                                                            <c:choose>
                                                                <c:when test="${h.daThanhToan}">
                                                                    <span class="badge badge-ok">Đã thanh toán</span>
                                                                    <span class="sub-meta sub-meta--ok"><c:out value="${h.phuongThucHienThi}"/></span>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <span class="badge badge-wait">Chưa thanh toán</span>
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </div>
                                                    </td>
                                                    <td style="text-align: right; white-space: nowrap;">
                                                        <c:choose>
                                                            <c:when test="${h.daThanhToan}">
                                                                <a href="${base}?datPhongId=${h.datPhongId}" class="btn-outline-ynwa btn-row">Xem / In</a>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <a href="${base}?datPhongId=${h.datPhongId}" class="btn-primary-ynwa btn-row">Thanh toán</a>
                                                            </c:otherwise>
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

                <%-- ==================== CHẾ ĐỘ 2: CHI TIẾT & THANH TOÁN HÓA ĐƠN ==================== --%>
                <c:otherwise>
                    <div class="print-only-brand">
                        <h2>YOU'LL NEVER WALK ALONE HOTEL</h2>
                        <p>PHIẾU THANH TOÁN DỊCH VỤ LƯU TRÚ</p>
                    </div>

                    <!-- THÔNG TIN CHUNG HÓA ĐƠN -->
                    <div class="panel dash-hero">
                        <div class="invoice-top-row">
                            <div>
                                <div class="pretitle" style="margin-bottom: 4px;">Phiếu thanh toán lưu trú</div>
                                <div class="invoice-title-group">
                                    <h3>Hóa đơn #${hoaDon.id}</h3>
                                    <c:choose>
                                        <c:when test="${hoaDon.daThanhToan}">
                                            <span class="badge badge-ok">Đã thanh toán (<c:out value="${hoaDon.phuongThucHienThi}"/>)</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-wait">Chưa thanh toán</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            <div class="dash-hero-actions no-print">
                                <button type="button" class="btn-dark-ynwa" onclick="window.print()">
                                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><polyline points="6 9 6 2 18 2 18 9"/><path d="M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2"/><rect x="6" y="14" width="12" height="8"/></svg>
                                    In hóa đơn
                                </button>
                                <a href="${base}" class="btn-outline-ynwa">&laquo; Danh sách hóa đơn</a>
                                <a href="${danhSachDatPhongUrl}" class="btn-outline-ynwa">Danh sách đặt phòng</a>
                            </div>
                        </div>

                        <div class="invoice-meta">
                            <div class="meta-tile">
                                <div class="meta-label">Khách hàng</div>
                                <div class="meta-value"><c:out value="${booking.tenKhach}"/></div>
                            </div>
                            <div class="meta-tile">
                                <div class="meta-label">Phòng đặt</div>
                                <div class="meta-value"><c:out value="${booking.soPhong}"/> &middot; Đơn #${booking.id}</div>
                            </div>
                            <div class="meta-tile">
                                <div class="meta-label">Thời gian ở</div>
                                <div class="meta-value"><c:out value="${booking.ngayDenHienThi}"/> &rarr; <c:out value="${booking.ngayDiHienThi}"/></div>
                            </div>
                            <div class="meta-tile">
                                <div class="meta-label">Ngày lập hóa đơn</div>
                                <div class="meta-value"><c:out value="${hoaDon.ngayTaoHienThi}"/></div>
                            </div>
                        </div>
                    </div>

                    <!-- TIỀN PHÒNG -->
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M2 18v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5"/><path d="M4 11V7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v4"/><path d="M2 16h20"/></svg>
                                </span>
                                <h3>Tiền phòng</h3>
                            </div>
                        </div>
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Phòng</th>
                                        <th>Từ</th>
                                        <th>Đến</th>
                                        <th>Số đêm</th>
                                        <th class="num-col">Đơn giá</th>
                                        <th class="num-col">Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="r" items="${doanO}">
                                        <tr>
                                            <td><span class="room-code"><c:out value="${r.soPhong}"/></span></td>
                                            <td class="date-cell"><c:out value="${r.tuNgayHienThi}"/></td>
                                            <td class="date-cell"><c:out value="${r.denNgayHienThi}"/></td>
                                            <td style="white-space: nowrap;">
                                                <c:choose>
                                                    <c:when test="${r.theoGio}">${r.soBlock} block (30 phút)</c:when>
                                                    <c:otherwise>${r.soDem}</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="num-col"><fmt:formatNumber value="${r.donGia}" pattern="#,##0"/> đ<c:if test="${r.theoGio}">/giờ</c:if></td>
                                            <td class="num-col due-col"><fmt:formatNumber value="${r.thanhTien}" pattern="#,##0"/> đ</td>
                                        </tr>
                                    </c:forEach>
                                    <tr class="total-row">
                                        <td colspan="5">Cộng tiền phòng</td>
                                        <td class="num-col"><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <!-- DỊCH VỤ -->
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8h1a4 4 0 0 1 0 8h-1"/><path d="M2 8h16v9a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4V8z"/><line x1="6" y1="1" x2="6" y2="4"/><line x1="10" y1="1" x2="10" y2="4"/><line x1="14" y1="1" x2="14" y2="4"/></svg>
                                </span>
                                <h3>Dịch vụ sử dụng</h3>
                            </div>
                        </div>
                        <c:choose>
                            <c:when test="${empty dsDichVu}">
                                <p class="empty-soft">Không sử dụng dịch vụ.</p>
                            </c:when>
                            <c:otherwise>
                                <div class="table-responsive">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Dịch vụ</th>
                                                <th>Số lượng</th>
                                                <th class="num-col">Đơn giá</th>
                                                <th class="num-col">Thành tiền</th>
                                                <th>Ngày</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="u" items="${dsDichVu}">
                                                <tr>
                                                    <td><strong><c:out value="${u.tenDichVu}"/></strong></td>
                                                    <td>${u.soLuong}</td>
                                                    <td class="num-col"><fmt:formatNumber value="${u.donGia}" pattern="#,##0"/> đ</td>
                                                    <td class="num-col due-col"><fmt:formatNumber value="${u.thanhTien}" pattern="#,##0"/> đ</td>
                                                    <td class="date-cell"><c:out value="${u.ngaySuDung}"/></td>
                                                </tr>
                                            </c:forEach>
                                            <tr class="total-row">
                                                <td colspan="3">Cộng dịch vụ</td>
                                                <td class="num-col"><fmt:formatNumber value="${tienDichVu}" pattern="#,##0"/> đ</td>
                                                <td></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <!-- KIỂM KÊ & ĐỀN BÙ THIẾT BỊ -->
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="8" y="2" width="8" height="4" rx="1" ry="1"/><path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/><path d="m9 14 2 2 4-4"/></svg>
                                </span>
                                <div>
                                    <h3>Kiểm kê &amp; đền bù thiết bị phòng <c:out value="${booking.soPhong}"/></h3>
                                    <span class="sub-meta">Các khoản hư hỏng, mất mát thiết bị được cộng trực tiếp vào tổng tiền hoá đơn.</span>
                                </div>
                            </div>
                            <a href="${kiemKeUrl}?datPhongId=${booking.id}" class="btn-outline-ynwa no-print">
                                ${hoaDon.daThanhToan ? 'Xem kiểm kê' : 'Mở trang kiểm kê'} &rarr;
                            </a>
                        </div>
                        <c:choose>
                            <c:when test="${empty dsDenBu}">
                                <p class="empty-soft">Không ghi nhận hư hỏng hoặc đền bù thiết bị cho đơn này.</p>
                            </c:when>
                            <c:otherwise>
                                <div class="table-responsive">
                                    <table>
    <thead>
        <tr>
            <th>Thiết bị</th>
            <th class="num-col">SL</th>
            <th class="num-col">Đơn giá</th>
            <th class="num-col">Thành tiền</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="db" items="${dsDenBu}">
            <tr>
                <td><strong><c:out value="${db.tenThietBi}"/></strong></td>
                <td class="num-col">${db.soLuong}</td>
                <td class="num-col"><fmt:formatNumber value="${db.donGia}" pattern="#,##0"/> đ</td>
                <td class="num-col due-col"><fmt:formatNumber value="${db.thanhTien}" pattern="#,##0"/> đ</td>
            </tr>
        </c:forEach>
        <tr class="total-row">
            <td colspan="3">Cộng tiền đền bù</td>
            <td class="num-col denbu-col"><fmt:formatNumber value="${tienDenBu}" pattern="#,##0"/> đ</td>
        </tr>
    </tbody>
</table>

                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <!-- TỔNG KẾT & THANH TOÁN -->
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <span class="head-icon" aria-hidden="true">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
                                </span>
                                <h3>Tổng kết thanh toán</h3>
                            </div>
                        </div>

                        <div class="summary-wrap ${hoaDon.daThanhToan ? 'summary-wrap--single' : ''}">
                            <div class="summary-box">
                                <table class="summary-table">
                                    <tbody>
                                        <tr>
                                            <td>Tiền phòng</td>
                                            <td><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</td>
                                        </tr>
                                        <tr>
                                            <td>Dịch vụ</td>
                                            <td><fmt:formatNumber value="${tienDichVu}" pattern="#,##0"/> đ</td>
                                        </tr>
                                        <tr>
                                            <td>Đền bù thiết bị</td>
                                            <td class="${tienDenBu > 0 ? 'denbu-col' : ''}"><fmt:formatNumber value="${tienDenBu}" pattern="#,##0"/> đ</td>
                                        </tr>
                                        <tr>
                                            <td><strong>Tổng tiền</strong></td>
                                            <td><strong><fmt:formatNumber value="${tong}" pattern="#,##0"/> đ</strong></td>
                                        </tr>
                                        <tr>
                                            <td>Giảm giá</td>
                                            <td class="discount-col">- <fmt:formatNumber value="${hoaDon.giamGia}" pattern="#,##0"/> đ</td>
                                        </tr>
                                        <tr>
                                            <td>Đã đặt cọc</td>
                                            <td>- <fmt:formatNumber value="${booking.tienCoc}" pattern="#,##0"/> đ</td>
                                        </tr>
                                        <tr class="grand-row ${conLai < 0 ? 'grand-row--refund' : ''}">
                                            <td>${conLai >= 0 ? 'Khách cần thanh toán' : 'Hoàn lại cho khách'}</td>
                                            <td><fmt:formatNumber value="${conLai >= 0 ? conLai : -conLai}" pattern="#,##0"/> đ</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>

                            <c:if test="${not hoaDon.daThanhToan}">
                                <div class="pay-stack no-print">
                                    <div class="pay-box">
                                        <h4>Cập nhật giảm giá</h4>
                                        <form action="${base}" method="post" class="inline-form">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="giamgia">
                                            <input type="hidden" name="datPhongId" value="${booking.id}">
                                            <input type="text" name="giamGia" placeholder="Số tiền giảm (VNĐ)..."
                                                   value="<c:out value='${empty giamGiaNhap ? hoaDon.giamGia : giamGiaNhap}'/>">
                                            <button type="submit" class="btn-outline-ynwa">Cập nhật</button>
                                        </form>
                                    </div>

                                    <div class="pay-box pay-box--confirm">
                                        <h4>Xác nhận thanh toán</h4>
                                        <form action="${base}" method="post" class="inline-form" id="confirmPayForm"
                                              data-invoice="#${hoaDon.id}"
                                              data-customer="<c:out value='${booking.tenKhach}'/>"
                                              data-room="<c:out value='${booking.soPhong}'/>"
                                              data-amount="<fmt:formatNumber value='${conLai >= 0 ? conLai : -conLai}' pattern='#,##0'/> đ"
                                              data-amount-label="${conLai >= 0 ? 'Khách cần thanh toán' : 'Hoàn lại cho khách'}"
                                              data-refund="${conLai < 0 ? 'true' : 'false'}"
                                              onsubmit="return ynwaConfirmPayment(event, this)">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="thanhtoan">
                                            <input type="hidden" name="datPhongId" value="${booking.id}">
                                            <select name="phuongThuc" id="phuongThucSelect">
                                                <option value="">-- Chọn phương thức --</option>
                                                <option value="TIEN_MAT">Tiền mặt</option>
                                                <option value="CHUYEN_KHOAN">Chuyển khoản</option>
                                            </select>
                                            <button type="submit" class="btn-primary-ynwa">Xác nhận đã thanh toán</button>
                                        </form>
                                        <div class="pay-inline-error" id="payMethodError" role="alert" aria-live="polite">
                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                                <circle cx="12" cy="12" r="10"/>
                                                <line x1="12" y1="8" x2="12" y2="12"/>
                                                <line x1="12" y1="16" x2="12.01" y2="16"/>
                                            </svg>
                                            <span>Vui lòng chọn phương thức thanh toán trước khi xác nhận.</span>
                                        </div>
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

<%-- POPUP XÁC NHẬN CUSTOM --%>
<div class="ynwa-cfm-backdrop no-print" id="ynwaConfirmBackdrop" aria-hidden="true">
    <div class="ynwa-cfm-dialog" id="ynwaConfirmDialog" role="dialog" aria-modal="true"
         aria-labelledby="ynwaConfirmTitle" aria-describedby="ynwaConfirmMessage">
        <button type="button" class="ynwa-cfm-close" id="ynwaConfirmClose" aria-label="Đóng">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                <line x1="18" y1="6" x2="6" y2="18"/>
                <line x1="6" y1="6" x2="18" y2="18"/>
            </svg>
        </button>

        <div class="ynwa-cfm-icon" id="ynwaConfirmIcon" aria-hidden="true"></div>
        <h3 class="ynwa-cfm-title" id="ynwaConfirmTitle">Xác nhận thanh toán</h3>
        <p class="ynwa-cfm-message" id="ynwaConfirmMessage"></p>

        <div class="ynwa-cfm-summary" id="ynwaConfirmSummary"></div>

        <div class="ynwa-cfm-actions">
            <button type="button" class="ynwa-cfm-btn ynwa-cfm-btn-cancel" id="ynwaConfirmCancel">Huỷ bỏ</button>
            <button type="button" class="ynwa-cfm-btn ynwa-cfm-btn-ok" id="ynwaConfirmOk">Xác nhận đã thu</button>
        </div>
    </div>
</div>

<script>
(function () {
    var backdrop = document.getElementById('ynwaConfirmBackdrop');
    var dialog = document.getElementById('ynwaConfirmDialog');
    var iconBox = document.getElementById('ynwaConfirmIcon');
    var titleEl = document.getElementById('ynwaConfirmTitle');
    var msgEl = document.getElementById('ynwaConfirmMessage');
    var summaryEl = document.getElementById('ynwaConfirmSummary');
    var okBtn = document.getElementById('ynwaConfirmOk');
    var cancelBtn = document.getElementById('ynwaConfirmCancel');
    var closeBtn = document.getElementById('ynwaConfirmClose');
    var paySelect = document.getElementById('phuongThucSelect');
    var payErr = document.getElementById('payMethodError');
    var onConfirmCb = null;
    var keepOpenFlag = false;
    var lastFocused = null;

    var ICONS = {
        success: '<svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">'
            + '<path d="M4 2v20l2-1 2 1 2-1 2 1 2-1 2 1 2-1 2 1V2l-2 1-2-1-2 1-2-1-2 1-2-1-2 1Z"/>'
            + '<path d="m9 12 2 2 4-4"/></svg>',
        refund: '<svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">'
            + '<path d="M3 12a9 9 0 1 0 3-6.7L3 8"/>'
            + '<path d="M3 3v5h5"/>'
            + '<path d="M12 7v5l3 2"/></svg>',
        warning: '<svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round">'
            + '<circle cx="12" cy="12" r="10"/>'
            + '<line x1="12" y1="8" x2="12" y2="12"/>'
            + '<line x1="12" y1="16" x2="12.01" y2="16"/></svg>',
        danger: '<svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round">'
            + '<path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3Z"/>'
            + '<line x1="12" y1="9" x2="12" y2="13"/>'
            + '<line x1="12" y1="17" x2="12.01" y2="17"/></svg>'
    };

    function clearPayError() {
        if (paySelect) paySelect.classList.remove('is-invalid', 'is-shaking');
        if (payErr) payErr.classList.remove('is-visible');
    }

    if (paySelect) {
        paySelect.addEventListener('change', function () {
            if (paySelect.value) clearPayError();
        });
    }

    function addRow(label, value, isTotal, isRefund) {
        var row = document.createElement('div');
        row.className = 'ynwa-cfm-row' + (isTotal ? ' is-total' : '') + (isRefund ? ' is-refund' : '');
        var s = document.createElement('span');
        s.textContent = label;
        var st = document.createElement('strong');
        st.textContent = value;
        row.appendChild(s);
        row.appendChild(st);
        summaryEl.appendChild(row);
    }

    function closeModal() {
        backdrop.classList.remove('is-open');
        backdrop.setAttribute('aria-hidden', 'true');
        okBtn.disabled = false;
        cancelBtn.disabled = false;
        closeBtn.disabled = false;
        keepOpenFlag = false;
        onConfirmCb = null;
        if (lastFocused && typeof lastFocused.focus === 'function') {
            try { lastFocused.focus({ preventScroll: true }); } catch (e) {}
        }
    }

    function openModal(opts, callback) {
        var variant = opts.variant || 'success';
        dialog.classList.remove('is-danger', 'is-warning', 'is-refund');
        if (variant === 'danger') dialog.classList.add('is-danger');
        if (variant === 'warning') dialog.classList.add('is-warning');
        if (variant === 'refund') dialog.classList.add('is-refund');

        iconBox.innerHTML = ICONS[variant] || ICONS.success;
        titleEl.textContent = opts.title || 'Xác nhận thao tác';
        msgEl.textContent = opts.message || '';
        okBtn.textContent = opts.okText || 'Xác nhận';
        cancelBtn.textContent = opts.cancelText || 'Huỷ bỏ';
        okBtn.disabled = false;
        cancelBtn.disabled = false;
        closeBtn.disabled = false;
        keepOpenFlag = Boolean(opts.keepOpenOnConfirm);

        summaryEl.innerHTML = '';
        var rows = opts.rows || [];
        for (var i = 0; i < rows.length; i++) {
            addRow(rows[i].label, rows[i].value, rows[i].total, rows[i].refund);
        }
        if (rows.length > 0) {
            summaryEl.classList.add('is-visible');
        } else {
            summaryEl.classList.remove('is-visible');
        }

        lastFocused = document.activeElement;
        onConfirmCb = callback;
        backdrop.classList.add('is-open');
        backdrop.setAttribute('aria-hidden', 'false');
        setTimeout(function () {
            try { okBtn.focus({ preventScroll: true }); } catch (e) {}
        }, 60);
    }

    function submitWithSubmitter(form, submitter) {
        form.dataset.ynwaConfirmed = '1';
        if (typeof form.requestSubmit === 'function') {
            if (submitter && submitter.form === form) {
                form.requestSubmit(submitter);
            } else {
                form.requestSubmit();
            }
            return;
        }
        if (submitter && submitter.name) {
            var hidden = document.createElement('input');
            hidden.type = 'hidden';
            hidden.name = submitter.name;
            hidden.value = submitter.value || '';
            form.appendChild(hidden);
        }
        form.submit();
    }

    okBtn.addEventListener('click', function () {
        if (okBtn.disabled) return;
        var cb = onConfirmCb;
        okBtn.disabled = true;
        cancelBtn.disabled = true;
        closeBtn.disabled = true;

        if (keepOpenFlag) {
            okBtn.textContent = 'Đang xử lý...';
            if (typeof cb === 'function') cb();
            return;
        }

        if (typeof cb === 'function') cb();
        closeModal();
    });

    cancelBtn.addEventListener('click', function () {
        if (!cancelBtn.disabled) closeModal();
    });
    closeBtn.addEventListener('click', function () {
        if (!closeBtn.disabled) closeModal();
    });
    backdrop.addEventListener('click', function (e) {
        if (e.target === backdrop && !closeBtn.disabled) closeModal();
    });
    document.addEventListener('keydown', function (e) {
        if (e.key === 'Escape' && backdrop.classList.contains('is-open') && !closeBtn.disabled) {
            closeModal();
        }
    });
    window.addEventListener('pageshow', closeModal);

    // Xác nhận thanh toán hóa đơn
    window.ynwaConfirmPayment = function (e, form) {
        if (form.dataset.ynwaConfirmed === '1') {
            delete form.dataset.ynwaConfirmed;
            return true;
        }
        if (e) e.preventDefault();

        var sel = form.querySelector('select[name="phuongThuc"]');
        if (sel && !sel.value) {
            if (payErr) payErr.classList.add('is-visible');
            sel.classList.add('is-invalid');
            sel.classList.remove('is-shaking');
            void sel.offsetWidth;
            sel.classList.add('is-shaking');
            sel.focus({ preventScroll: true });
            return false;
        }
        clearPayError();

        var submitter = (e && e.submitter) ? e.submitter : null;
        var invoice = form.getAttribute('data-invoice') || '';
        var customer = (form.getAttribute('data-customer') || '').trim();
        var room = (form.getAttribute('data-room') || '').trim();
        var amount = (form.getAttribute('data-amount') || '').trim();
        var amountLabel = form.getAttribute('data-amount-label') || 'Khách cần thanh toán';
        var isRefund = form.getAttribute('data-refund') === 'true';
        var methodText = (sel && sel.options && sel.selectedIndex >= 0)
            ? (sel.options[sel.selectedIndex].text || '').trim()
            : '';

        var rows = [];
        if (invoice) rows.push({ label: 'Mã hóa đơn', value: invoice });
        if (customer) rows.push({ label: 'Khách hàng', value: customer });
        if (room) rows.push({ label: 'Phòng', value: room });
        if (methodText) rows.push({ label: 'Phương thức', value: methodText });
        if (amount) rows.push({ label: amountLabel, value: amount, total: true, refund: isRefund });

        openModal({
            variant: isRefund ? 'refund' : 'success',
            title: isRefund ? 'Xác nhận hoàn tiền' : 'Xác nhận thanh toán',
            message: isRefund
                ? ('Xác nhận thanh toán và hoàn tiền cho hóa đơn ' + invoice + '?')
                : ('Xác nhận đã thu tiền cho hóa đơn ' + invoice + '?'),
            okText: isRefund ? 'Xác nhận hoàn tiền' : 'Xác nhận đã thu',
            cancelText: 'Huỷ bỏ',
            keepOpenOnConfirm: true,
            rows: rows
        }, function () {
            submitWithSubmitter(form, submitter);
        });
        return false;
    };

    // Hàm dùng chung cho các nút xóa/hủy khác nếu cần
    window.ynwaConfirmSubmit = function (e, form, message, customOpts) {
        if (form.dataset.ynwaConfirmed === '1') {
            delete form.dataset.ynwaConfirmed;
            return true;
        }
        if (e) e.preventDefault();
        var submitter = (e && e.submitter) ? e.submitter : null;
        var opts = customOpts || {};
        openModal({
            variant: opts.variant || 'warning',
            title: opts.title || 'Xác nhận thao tác',
            message: message || 'Bạn có chắc chắn muốn thực hiện thao tác này?',
            okText: opts.okText || 'Xác nhận',
            cancelText: opts.cancelText || 'Huỷ bỏ',
            rows: opts.rows || []
        }, function () {
            submitWithSubmitter(form, submitter);
        });
        return false;
    };

    window.ynwaConfirmLink = function (e, el, message, customOpts) {
        if (e) e.preventDefault();
        var opts = customOpts || {};
        openModal({
            variant: opts.variant || 'danger',
            title: opts.title || 'Xác nhận thao tác',
            message: message || 'Bạn có chắc chắn muốn tiếp tục?',
            okText: opts.okText || 'Xác nhận',
            cancelText: opts.cancelText || 'Huỷ bỏ'
        }, function () {
            if (el && el.href) window.location.href = el.href;
        });
        return false;
    };
})();
</script>
</body>
</html>
