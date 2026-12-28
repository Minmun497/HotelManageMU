<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User u = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String tenHienThi = (u != null && u.getTenDangNhap() != null) ? u.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý đặt phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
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
        .btn-primary-ynwa:hover:not(:disabled),
        a.btn-primary-ynwa:hover,
        button.btn-primary-ynwa:hover:not(:disabled) {
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }
        .btn-primary-ynwa:disabled,
        button.btn-primary-ynwa:disabled {
            opacity: 0.65;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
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
        .btn-outline-ynwa:hover:not(:disabled),
        a.btn-outline-ynwa:hover,
        button.btn-outline-ynwa:hover:not(:disabled) {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            text-decoration: none;
        }
        .btn-outline-ynwa:disabled,
        button.btn-outline-ynwa:disabled {
            opacity: 0.6;
            cursor: not-allowed;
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

        /* Alert nâng cấp đồng bộ dichvu.jsp & khachhang.jsp */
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

        /* Modal xác nhận dùng chung (không dùng backdrop-filter để tối ưu FPS) */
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
        .ynwa-modal__target-coc {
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

        /* Inline panel: Đề xuất chuyển phòng & Gia hạn */
        .inline-panel {
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF7F2 100%);
            border: 1.5px solid var(--sand-300, #DCC1AA);
            border-left: 4px solid var(--sand-500, #B68D65);
            border-radius: var(--radius-lg, 14px);
            padding: 18px 22px;
            margin-bottom: 20px;
            box-shadow: var(--shadow-sm, 0 2px 10px rgba(22, 16, 12, 0.04));
        }
        .inline-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            padding-bottom: 12px;
            margin-bottom: 14px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
        }
        .inline-card-header h4 {
            margin: 0;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 15.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .extend-desc {
            font-size: 13.5px;
            color: var(--text-body, #3A3028);
            margin: 0 0 14px;
            line-height: 1.5;
        }
        .form-inline {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .form-inline label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }
        .form-inline input[type="date"] {
            height: 38px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            background: #FFFFFF;
            color: var(--text-dark, #1E1712);
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .form-inline input[type="date"]:focus {
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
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
        .filter-group label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }
        .filter-group select {
            height: 38px;
            min-width: 200px;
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

        /* Badge trạng thái đồng màu home.jsp & phong.jsp */
        .status-stack {
            display: inline-flex;
            flex-direction: column;
            align-items: flex-start;
            gap: 4px;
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

        .badge-noshow {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 2px 8px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 600;
            background: #FFF1F0;
            color: #B42318;
            border: 1px solid #F5C2C2;
            white-space: nowrap;
        }

        .badge-src {
            display: inline-flex;
            align-items: center;
            padding: 3px 10px;
            border-radius: 8px;
            font-size: 11.5px;
            font-weight: 600;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            color: var(--espresso-700, #4A3525);
            white-space: nowrap;
        }

        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
            flex-wrap: nowrap;
        }

        @media (max-width: 720px) {
            .filter-group {
                width: 100%;
            }
            .filter-group select {
                width: 100%;
                min-width: 0;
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
            <h2>Quản lý đặt phòng</h2>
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

            <c:set var="msgOk" value="${not empty thongBao ? thongBao : (not empty thanhCong ? thanhCong : (param.dat == 'ok' ? 'Tạo đặt phòng thành công!' : ''))}"/>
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
                        <div class="pretitle">Vận hành lễ tân &amp; lưu trú</div>
                        <h3>Danh sách &amp; xử lý đặt phòng</h3>
                    </div>
                    <div class="dash-hero-actions">
                        <a href="${base.replace('/datphong', '/phonghop')}" class="btn-outline-ynwa">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                            + Đặt phòng họp
                        </a>
                        <a href="${timPhongUrl}" class="btn-primary-ynwa">+ Đặt phòng mới</a>
                    </div>
                </div>
            </div>

            <!-- ĐỀ XUẤT CHUYỂN PHÒNG KHI GIA HẠN BỊ TRÙNG LỊCH -->
            <c:if test="${phongDeXuat != null}">
                <div class="inline-panel">
                    <div class="inline-card-header">
                        <h4>Đề xuất chuyển phòng tương đương để gia hạn đơn #${datPhongIdGiaHan}</h4>
                    </div>
                    <p class="extend-desc">
                        Chuyển sang <strong>Phòng <c:out value="${phongDeXuat.soPhong}"/></strong>
                        (<c:out value="${phongDeXuat.tenLoai}"/>) đến ngày <strong><c:out value="${ngayDiMoiGiaHan}"/></strong>:
                    </p>
                    <form action="${base}" method="post" class="form-inline">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="giahanchuyen">
                        <input type="hidden" name="id" value="${datPhongIdGiaHan}">
                        <input type="hidden" name="phongMoiId" value="${phongDeXuat.id}">
                        <input type="hidden" name="ngayDiMoi" value="${ngayDiMoiGiaHan}">
                        <button type="submit" class="btn-primary-ynwa">Xác nhận chuyển phòng &amp; gia hạn</button>
                        <a href="${base}" class="btn-outline-ynwa">Bỏ qua</a>
                    </form>
                </div>
            </c:if>

            <!-- KHUNG FORM GIA HẠN NGÀY TRẢ PHÒNG -->
            <div id="boxGiaHan" class="inline-panel" style="display: none;">
                <div class="inline-card-header">
                    <h4 id="tieuDeGiaHan">Gia hạn trả phòng</h4>
                    <button type="button" class="btn-outline-ynwa btn-row" onclick="dongGiaHan()">Đóng</button>
                </div>
                <form action="${base}" method="post" class="form-inline">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="giahan">
                    <input type="hidden" name="id" id="giaHanId" value="">
                    <label for="ngayDiMoiInput">Ngày trả phòng mới:</label>
                    <input type="date" id="ngayDiMoiInput" name="ngayDiMoi" required>
                    <button type="submit" class="btn-primary-ynwa">Lưu gia hạn</button>
                    <button type="button" class="btn-outline-ynwa" onclick="dongGiaHan()">Hủy</button>
                </form>
            </div>

            <!-- BỘ LỌC TRẠNG THÁI -->
            <div class="panel filter-panel">
                <form action="${base}" method="get" class="filter-group">
                    <label for="filterTrangThai">Trạng thái:</label>
                    <select id="filterTrangThai" name="trangThai">
                        <option value="">Tất cả trạng thái</option>
                        <option value="CHO_XAC_NHAN" ${trangThai == 'CHO_XAC_NHAN' ? 'selected' : ''}>Chờ xác nhận</option>
                        <option value="DA_XAC_NHAN" ${trangThai == 'DA_XAC_NHAN' ? 'selected' : ''}>Đã xác nhận</option>
                        <option value="DA_NHAN_PHONG" ${trangThai == 'DA_NHAN_PHONG' ? 'selected' : ''}>Đã nhận phòng</option>
                        <option value="DA_TRA_PHONG" ${trangThai == 'DA_TRA_PHONG' ? 'selected' : ''}>Đã trả phòng</option>
                        <option value="HUY" ${trangThai == 'HUY' ? 'selected' : ''}>Đã hủy</option>
                    </select>
                    <button type="submit" class="btn-dark-ynwa">Lọc</button>
                    <a href="${base}" class="btn-outline-ynwa">Xóa lọc</a>
                </form>
            </div>

            <!-- ĐẾM SỐ ĐƠN HIỆN CÓ -->
            <c:set var="soDon" value="0"/>
            <c:forEach var="tmpCount" items="${dsDatPhong}">
                <c:set var="soDon" value="${soDon + 1}"/>
            </c:forEach>

            <!-- DANH SÁCH ĐẶT PHÒNG -->
            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <span class="head-icon" aria-hidden="true">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                        </span>
                        <h3>Danh sách đặt phòng</h3>
                    </div>
                    <span class="count-chip">${soDon} đơn</span>
                </div>

                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Khách</th>
                                <th>Phòng</th>
                                <th>Nhận phòng</th>
                                <th>Trả phòng</th>
                                <th class="num-col">Tiền cọc</th>
                                <th>Trạng thái</th>
                                <th>Nguồn</th>
                                <th class="actions-col">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsDatPhong}">
                                    <tr>
                                        <td colspan="9" class="empty">Chưa có đặt phòng nào.</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="b" items="${dsDatPhong}">
                                        <fmt:formatNumber value="${b.tienCoc}" pattern="#,##0" var="tienCocFmt"/>
                                        <c:set var="coCoc" value="${b.tienCoc != null && b.tienCoc > 0}"/>
                                        <tr>
                                            <td><strong>#${b.id}</strong></td>
                                            <td><strong><c:out value="${b.tenKhach}"/></strong></td>
                                            <td><span class="room-code"><c:out value="${b.soPhong}"/></span></td>
                                            <td class="date-cell"><c:out value="${b.ngayDenHienThi}"/></td>
                                            <td class="date-cell"><c:out value="${b.ngayDiHienThi}"/></td>
                                            <td class="num-col price-val">${tienCocFmt} đ</td>
                                            <td>
                                                <div class="status-stack">
                                                    <c:choose>
                                                        <c:when test="${b.trangThai == 'CHO_XAC_NHAN'}">
                                                            <span class="badge badge-wait"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:when test="${b.trangThai == 'DA_XAC_NHAN'}">
                                                            <span class="badge badge-ok"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:when test="${b.trangThai == 'DA_NHAN_PHONG'}">
                                                            <span class="badge badge-in"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:when test="${b.trangThai == 'DA_TRA_PHONG'}">
                                                            <span class="badge badge-out"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:when test="${b.trangThai == 'HUY' || b.trangThai == 'DA_HUY'}">
                                                            <span class="badge badge-cancel"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge badge-other"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <c:if test="${b.quaNgayDen}">
                                                        <span class="badge-noshow">Quá ngày đến (no-show)</span>
                                                    </c:if>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="badge-src">
                                                    <c:choose>
                                                        <c:when test="${b.nguon == 'ONLINE'}">Online</c:when>
                                                        <c:when test="${b.nguon == 'TRUC_TIEP'}">Trực tiếp</c:when>
                                                        <c:otherwise><c:out value="${b.nguon}"/></c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <c:if test="${b.trangThai == 'CHO_XAC_NHAN'}">
                                                        <form action="${base}" method="post" style="display:inline">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="xacnhan">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="submit" class="btn-primary-ynwa btn-row">Xác nhận</button>
                                                        </form>
                                                        <form action="${base}" method="post" style="display:inline">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="tuchoi">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="button" class="btn-danger-ynwa btn-row"
                                                                    data-mode="tuchoi"
                                                                    data-id="${b.id}"
                                                                    data-khach="<c:out value='${b.tenKhach}'/>"
                                                                    data-phong="<c:out value='${b.soPhong}'/>"
                                                                    data-ngay-den="<c:out value='${b.ngayDenHienThi}'/>"
                                                                    data-ngay-di="<c:out value='${b.ngayDiHienThi}'/>"
                                                                    data-coc="${tienCocFmt} đ"
                                                                    data-co-coc="${coCoc}"
                                                                    data-tt-label="<c:out value='${b.trangThaiHienThi}'/>"
                                                                    data-tt-class="badge badge-wait"
                                                                    data-no-show="${b.quaNgayDen}"
                                                                    onclick="moModalDP(this)">Từ chối</button>
                                                        </form>
                                                    </c:if>

                                                    <c:if test="${b.trangThai == 'DA_XAC_NHAN'}">
                                                        <c:if test="${b.denNgayNhan}">
                                                            <form action="${base}" method="post" style="display:inline">
                                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                                <input type="hidden" name="action" value="nhanphong">
                                                                <input type="hidden" name="id" value="${b.id}">
                                                                <button type="submit" class="btn-primary-ynwa btn-row">Nhận phòng</button>
                                                            </form>
                                                        </c:if>
                                                        <form action="${base}" method="post" style="display:inline">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="huy">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="button" class="btn-danger-ynwa btn-row"
                                                                    data-mode="huy"
                                                                    data-id="${b.id}"
                                                                    data-khach="<c:out value='${b.tenKhach}'/>"
                                                                    data-phong="<c:out value='${b.soPhong}'/>"
                                                                    data-ngay-den="<c:out value='${b.ngayDenHienThi}'/>"
                                                                    data-ngay-di="<c:out value='${b.ngayDiHienThi}'/>"
                                                                    data-coc="${tienCocFmt} đ"
                                                                    data-co-coc="${coCoc}"
                                                                    data-tt-label="<c:out value='${b.trangThaiHienThi}'/>"
                                                                    data-tt-class="badge badge-ok"
                                                                    data-no-show="${b.quaNgayDen}"
                                                                    onclick="moModalDP(this)">Hủy</button>
                                                        </form>
                                                    </c:if>

                                                    <c:if test="${b.trangThai == 'DA_NHAN_PHONG'}">
                                                        <a href="${dichVuUrl}?datPhongId=${b.id}" class="btn-outline-ynwa btn-row">Gọi dịch vụ</a>
                                                        <button type="button" class="btn-outline-ynwa btn-row"
                                                                data-so-phong="<c:out value='${b.soPhong}'/>"
                                                                onclick="moGiaHan(${b.id}, this.dataset.soPhong)">Gia hạn</button>
                                                        <form action="${base}" method="post" style="display:inline">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="traphong">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="button" class="btn-primary-ynwa btn-row"
                                                                    data-mode="traphong"
                                                                    data-id="${b.id}"
                                                                    data-khach="<c:out value='${b.tenKhach}'/>"
                                                                    data-phong="<c:out value='${b.soPhong}'/>"
                                                                    data-ngay-den="<c:out value='${b.ngayDenHienThi}'/>"
                                                                    data-ngay-di="<c:out value='${b.ngayDiHienThi}'/>"
                                                                    data-coc="${tienCocFmt} đ"
                                                                    data-co-coc="${coCoc}"
                                                                    data-tt-label="<c:out value='${b.trangThaiHienThi}'/>"
                                                                    data-tt-class="badge badge-in"
                                                                    data-no-show="${b.quaNgayDen}"
                                                                    onclick="moModalDP(this)">Trả phòng</button>
                                                        </form>
                                                    </c:if>

                                                    <c:if test="${b.trangThai == 'DA_TRA_PHONG'}">
                                                        <a href="${hoaDonUrl}?datPhongId=${b.id}" class="btn-outline-ynwa btn-row">Hóa đơn</a>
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

<div id="modalXacNhanDP" class="ynwa-modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="modalDPTitle" aria-hidden="true">
    <div class="ynwa-modal">
        <div class="ynwa-modal__head">
            <span id="modalDPIcon" class="ynwa-modal__icon" aria-hidden="true">
                <svg id="iconDPCheckout" style="display:none;" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                <svg id="iconDPDanger" style="display:none;" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
            </span>
            <div class="ynwa-modal__titles">
                <h4 id="modalDPTitle">Xác nhận thao tác</h4>
                <p id="modalDPSub">Kiểm tra kỹ thông tin đơn đặt phòng trước khi tiếp tục.</p>
            </div>
            <button type="button" class="ynwa-modal__close" aria-label="Đóng" onclick="dongModalDP()">&times;</button>
        </div>

        <div class="ynwa-modal__body">
            <div class="ynwa-modal__target">
                <div style="min-width: 0;">
                    <div class="ynwa-modal__target-name" id="modalDPTen">-</div>
                    <div class="ynwa-modal__target-meta" id="modalDPMeta">-</div>
                    <span class="ynwa-modal__target-coc" id="modalDPCoc">Tiền cọc: 0 đ</span>
                </div>
                <div class="ynwa-modal__badges">
                    <span id="modalDPBadge" class="badge badge-other">-</span>
                    <span id="modalDPNoShow" class="badge-noshow" style="display:none;">Quá ngày đến (no-show)</span>
                </div>
            </div>
            <div id="modalDPGhiChu" class="ynwa-modal__note">-</div>
        </div>

        <div class="ynwa-modal__foot">
            <button type="button" id="btnHuyDP" class="btn-outline-ynwa" onclick="dongModalDP()">Hủy</button>
            <button type="button" id="btnXacNhanDP" class="btn-primary-ynwa" onclick="xacNhanDP()">Xác nhận</button>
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

    function moGiaHan(id, soPhong) {
        var idInput = document.getElementById('giaHanId');
        var title = document.getElementById('tieuDeGiaHan');
        var box = document.getElementById('boxGiaHan');
        if (!box || !idInput || !title) return;
        idInput.value = id;
        title.textContent = 'Gia hạn trả phòng — Đơn #' + id + ' (Phòng ' + soPhong + ')';
        box.style.display = 'block';
        box.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        var dateInput = box.querySelector('input[name="ngayDiMoi"]');
        if (dateInput) dateInput.focus();
    }
    function dongGiaHan() {
        var box = document.getElementById('boxGiaHan');
        if (box) box.style.display = 'none';
    }

    var formCanXuLyDP = null;
    var nutMoModalDP = null;
    var dangGuiDP = false;
    var nhanDangXuLyDP = 'Đang xử lý...';

    function moModalDP(btn) {
        nutMoModalDP = btn;
        formCanXuLyDP = btn.closest('form');
        dangGuiDP = false;

        var mode = btn.dataset.mode || '';
        var id = btn.dataset.id || '';
        var khach = btn.dataset.khach || '-';
        var phong = btn.dataset.phong || '-';
        var ngayDen = btn.dataset.ngayDen || '-';
        var ngayDi = btn.dataset.ngayDi || '-';
        var coc = btn.dataset.coc || '0 đ';
        var coCoc = btn.dataset.coCoc === 'true';
        var ttLabel = btn.dataset.ttLabel || '';
        var ttClass = btn.dataset.ttClass || 'badge badge-other';
        var noShow = btn.dataset.noShow === 'true';

        document.getElementById('modalDPTen').textContent = 'Đơn #' + id + ' — ' + khach;
        document.getElementById('modalDPMeta').textContent = 'Phòng ' + phong + ' • ' + ngayDen + ' → ' + ngayDi;
        document.getElementById('modalDPCoc').textContent = 'Tiền cọc: ' + coc;

        var badge = document.getElementById('modalDPBadge');
        badge.className = ttClass;
        badge.textContent = ttLabel;

        var noShowEl = document.getElementById('modalDPNoShow');
        noShowEl.style.display = noShow ? 'inline-flex' : 'none';

        var iconWrap = document.getElementById('modalDPIcon');
        var iconCheckout = document.getElementById('iconDPCheckout');
        var iconDanger = document.getElementById('iconDPDanger');
        var title = document.getElementById('modalDPTitle');
        var sub = document.getElementById('modalDPSub');
        var note = document.getElementById('modalDPGhiChu');
        var btnOk = document.getElementById('btnXacNhanDP');
        var btnHuy = document.getElementById('btnHuyDP');

        btnOk.disabled = false;
        btnHuy.disabled = false;

        if (mode === 'traphong') {
            iconWrap.className = 'ynwa-modal__icon ynwa-modal__icon--primary';
            iconCheckout.style.display = '';
            iconDanger.style.display = 'none';
            title.textContent = 'Xác nhận trả phòng';
            sub.textContent = 'Hoàn tất lưu trú và chuyển sang xuất hóa đơn.';
            note.className = 'ynwa-modal__note ynwa-modal__note--info';
            note.textContent = coCoc
                ? 'Đơn sẽ chuyển sang trạng thái Đã trả phòng và sẵn sàng xuất hóa đơn. Tiền cọc ' + coc + ' sẽ được đối trừ khi thanh toán.'
                : 'Đơn sẽ chuyển sang trạng thái Đã trả phòng và sẵn sàng xuất hóa đơn thanh toán cho khách.';
            btnOk.className = 'btn-primary-ynwa';
            btnOk.textContent = 'Xác nhận trả phòng';
            nhanDangXuLyDP = 'Đang trả phòng...';
        } else if (mode === 'tuchoi') {
            iconWrap.className = 'ynwa-modal__icon';
            iconCheckout.style.display = 'none';
            iconDanger.style.display = '';
            title.textContent = 'Xác nhận từ chối đặt phòng';
            sub.textContent = 'Kiểm tra kỹ thông tin trước khi từ chối đơn.';
            note.className = 'ynwa-modal__note';
            note.textContent = coCoc
                ? 'Đơn đặt phòng sẽ bị từ chối và không thể hoàn tác. Lưu ý kiểm tra tiền cọc ' + coc + ' (nếu đã thu).'
                : 'Đơn đặt phòng sẽ bị từ chối và chuyển sang trạng thái Đã hủy. Thao tác này không thể hoàn tác.';
            btnOk.className = 'btn-danger-solid-ynwa';
            btnOk.textContent = 'Xác nhận từ chối';
            nhanDangXuLyDP = 'Đang từ chối...';
        } else {
            iconWrap.className = 'ynwa-modal__icon';
            iconCheckout.style.display = 'none';
            iconDanger.style.display = '';
            title.textContent = 'Xác nhận hủy đặt phòng';
            sub.textContent = 'Kiểm tra kỹ tiền cọc và thời gian lưu trú.';
            if (coCoc) {
                note.className = 'ynwa-modal__note ynwa-modal__note--warn';
                note.textContent = 'Đơn này có tiền cọc ' + coc + ' — cần hoàn lại cho khách khi hủy. Thao tác không thể hoàn tác.';
            } else {
                note.className = 'ynwa-modal__note';
                note.textContent = 'Đơn đặt phòng sẽ chuyển sang trạng thái Đã hủy và giải phóng lịch phòng. Thao tác không thể hoàn tác.';
            }
            btnOk.className = 'btn-danger-solid-ynwa';
            btnOk.textContent = 'Xác nhận hủy đơn';
            nhanDangXuLyDP = 'Đang hủy...';
        }

        var modal = document.getElementById('modalXacNhanDP');
        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        btnHuy.focus();
    }

    function dongModalDP() {
        var modal = document.getElementById('modalXacNhanDP');
        if (!modal) return;
        modal.classList.remove('is-open');
        modal.setAttribute('aria-hidden', 'true');
        var nutCu = nutMoModalDP;
        formCanXuLyDP = null;
        nutMoModalDP = null;
        dangGuiDP = false;
        if (nutCu) nutCu.focus();
    }

    function xacNhanDP() {
        if (!formCanXuLyDP || dangGuiDP) return;
        dangGuiDP = true;
        var btnOk = document.getElementById('btnXacNhanDP');
        var btnHuy = document.getElementById('btnHuyDP');
        btnOk.disabled = true;
        btnHuy.disabled = true;
        btnOk.textContent = nhanDangXuLyDP;
        formCanXuLyDP.submit();
    }

    document.getElementById('modalXacNhanDP').addEventListener('click', function (e) {
        if (e.target === this) dongModalDP();
    });

    document.addEventListener('keydown', function (e) {
        var modal = document.getElementById('modalXacNhanDP');
        if (e.key === 'Escape' && modal && modal.classList.contains('is-open')) {
            dongModalDP();
        }
    });
</script>
</body>
</html>
