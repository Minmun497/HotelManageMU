<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ page import="com.mycompany.hotelmumanage.util.DBConnection" %>
<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.ResultSet" %>
<%@ page import="java.util.HashMap, java.util.Map" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User u = (User) session.getAttribute("user");
    boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());
    String ctx = request.getContextPath();
    String tenHienThi = (u != null && u.getTenDangNhap() != null) ? u.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";

    // Tra cứu so_phong -> id để gọi popup thiết bị mà không phụ thuộc model sơ đồ có getter id hay chưa
    Map<String, Integer> mapPhongId = new HashMap<>();
    if (quanLy) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT id, so_phong FROM phong");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String sp = rs.getString("so_phong");
                if (sp != null) {
                    mapPhongId.put(sp.trim().toUpperCase(), rs.getInt("id"));
                }
            }
        } catch (Exception ignored) {
            // Không chặn hiển thị sơ đồ nếu lỗi tra cứu phụ
        }
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sơ đồ phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        /* ===== ALERT ĐỒNG BỘ ===== */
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

        /* ===== THANH CÔNG CỤ LỌC & SỐ Ô MỖI TẦNG ===== */
        .toolbar-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
        }
        .filter-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .filter-chip {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 15px;
            margin-left: 0;
            border-radius: 999px;
            border: 1.5px solid var(--sand-200);
            background: var(--sand-50);
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            cursor: pointer;
            box-shadow: none;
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
        .dot {
            width: 9px;
            height: 9px;
            border-radius: 50%;
            display: inline-block;
            flex-shrink: 0;
        }
        .dot-trong { background: #16A34A; }
        .dot-dango { background: #2563EB; }
        .dot-dondep { background: #7C3AED; }
        .dot-baotri { background: #DC2626; }

        .slot-ctrl {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            padding: 5px 12px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1.5px solid var(--sand-200);
            font-size: 12.5px;
            font-weight: 600;
            color: var(--text-muted);
        }
        .slot-btn {
            width: 24px;
            height: 24px;
            min-width: 24px;
            min-height: 0;
            padding: 0;
            margin-left: 0;
            border-radius: 50%;
            border: 1px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 15px;
            font-weight: 700;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: none;
            transition: var(--transition);
        }
        .slot-btn:hover {
            background: var(--espresso-800);
            border-color: var(--espresso-800);
            color: #FFFFFF;
            transform: none;
            box-shadow: none;
        }
        .slot-val {
            min-width: 14px;
            text-align: center;
            color: var(--espresso-900);
            font-weight: 800;
        }

        /* ===== KHUNG MẶT CẮT TÒA NHÀ ===== */
        .building-scroll {
            overflow-x: auto;
            padding: 4px 18px 16px;
            margin: 0 -18px;
        }
        .building-wrap {
            min-width: 680px;
            max-width: 1240px;
            margin: 0 auto;
        }

        .building-roof {
            background: linear-gradient(180deg, #2A1E16 0%, var(--espresso-900, #1F1712) 100%);
            border-radius: 14px 14px 0 0;
            padding: 14px 24px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            border-bottom: 4px solid var(--sand-500);
            margin: 0 -8px;
            box-shadow: 0 6px 18px rgba(22, 16, 12, 0.14);
        }
        .roof-brand {
            font-family: var(--font-2);
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 0.2em;
            text-transform: uppercase;
            color: var(--sand-400);
        }
        .roof-summary {
            font-size: 12px;
            font-weight: 500;
            color: rgba(250, 246, 241, 0.72);
        }

        .building-body {
            border-left: 7px solid var(--espresso-800);
            border-right: 7px solid var(--espresso-800);
            background: #FFFFFF;
            box-shadow: var(--shadow-md);
        }

        /* Một tầng mặt cắt */
        .floor-row {
            display: grid;
            grid-template-columns: 126px 1fr;
            border-bottom: 8px solid var(--espresso-800);
        }

        .floor-label-col {
            background: linear-gradient(180deg, #2B2018 0%, #231912 100%);
            color: #FAF6F1;
            border-right: 4px solid var(--sand-500);
            padding: 16px 10px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            gap: 5px;
        }
        .floor-name {
            font-family: var(--font-2);
            font-size: 16px;
            font-weight: 800;
            color: #FFFFFF;
            letter-spacing: 0.02em;
            line-height: 1.2;
        }
        .floor-count {
            font-size: 11px;
            font-weight: 600;
            color: var(--sand-400);
            background: rgba(201, 165, 142, 0.12);
            border: 1px solid rgba(201, 165, 142, 0.25);
            padding: 2px 9px;
            border-radius: 999px;
        }
        .floor-stair-icon {
            margin-top: 6px;
            width: 30px;
            height: 22px;
            border-radius: 4px;
            border: 1px solid rgba(201, 165, 142, 0.35);
            background: rgba(255, 255, 255, 0.04);
            display: flex;
            align-items: center;
            justify-content: center;
            color: rgba(201, 165, 142, 0.72);
        }

        .floor-rooms {
            display: grid;
            grid-template-columns: repeat(4, minmax(140px, 1fr));
            gap: 12px;
            padding: 14px;
            background: #FCFBF8;
            align-items: stretch;
        }

        /* Ô ĐÃ CÓ PHÒNG */
        @keyframes ynwaRoomPulse {
            0% { box-shadow: 0 0 0 0 rgba(22, 163, 74, 0.45); }
            70% { box-shadow: 0 0 0 9px rgba(22, 163, 74, 0); }
            100% { box-shadow: 0 0 0 0 rgba(22, 163, 74, 0); }
        }
        .room-card {
            position: relative;
            min-height: 132px;
            border-radius: 10px;
            padding: 14px 14px 12px;
            border: 1px solid var(--border-hairline);
            border-top: 4px solid var(--sand-500);
            background: #FFFFFF;
            box-shadow: var(--shadow-sm);
            transition: transform 0.18s ease, box-shadow 0.18s ease, opacity 0.22s ease, filter 0.22s ease, border-color 0.18s ease;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            gap: 8px;
            overflow: hidden;
        }
        .room-card:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }
        .room-card.is-clickable {
            cursor: pointer;
        }
        .room-card.is-clickable:focus-visible {
            outline: 2.5px solid var(--sand-500, #B68D65);
            outline-offset: 2px;
        }
        .room-equip-cue {
            position: absolute;
            top: 10px;
            right: 10px;
            z-index: 3;
            font-size: 11px;
            font-weight: 700;
            color: var(--espresso-800, #2E2219);
            background: rgba(255, 255, 255, 0.9);
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 999px;
            padding: 2px 8px;
            opacity: 0;
            transform: translateY(-2px);
            transition: opacity 0.18s ease, transform 0.18s ease;
            pointer-events: none;
        }
        .room-card.is-clickable:hover .room-equip-cue,
        .room-card.is-clickable:focus-visible .room-equip-cue {
            opacity: 1;
            transform: translateY(0);
        }
        .room-card.is-just-added {
            border-color: #16A34A;
            animation: ynwaRoomPulse 1.1s ease-out 2;
        }
        .room-card.is-dimmed {
            opacity: 0.18;
            filter: grayscale(0.5);
        }
        .room-card .room-head {
            position: relative;
            z-index: 2;
            display: flex;
            flex-direction: column;
            gap: 3px;
        }
        .room-card .room-num {
            font-family: var(--font-2);
            font-size: 23px;
            font-weight: 800;
            color: var(--espresso-900);
            letter-spacing: -0.02em;
            line-height: 1.08;
        }
        .room-card .room-type {
            font-size: 12.5px;
            color: var(--text-muted);
            font-weight: 500;
        }
        .room-card .room-status {
            position: relative;
            z-index: 2;
            margin-top: 6px;
            display: inline-flex;
            align-items: center;
            align-self: flex-start;
            gap: 6px;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 11.2px;
            font-weight: 700;
        }
        .room-bed-bg {
            position: absolute;
            right: 10px;
            bottom: 10px;
            opacity: 0.22;
            pointer-events: none;
            z-index: 1;
        }

        .room-card.trangthai-trong { border-top-color: #16A34A; background: #F5FCF7; }
        .room-card.trangthai-trong .room-status { background: var(--ok-bg); color: var(--ok-text); }

        .room-card.trangthai-dango { border-top-color: #2563EB; background: #F3F8FF; }
        .room-card.trangthai-dango .room-status { background: var(--info-bg); color: var(--info-text); }

        .room-card.trangthai-dondep { border-top-color: #7C3AED; background: #F9F5FF; }
        .room-card.trangthai-dondep .room-status { background: var(--clean-bg); color: var(--clean-text); }

        .room-card.trangthai-baotri { border-top-color: #DC2626; background: #FEF6F6; }
        .room-card.trangthai-baotri .room-status { background: var(--err-bg); color: var(--err-text); }

        .room-card.trangthai-khac { border-top-color: var(--sand-400); background: #FCFBF9; }
        .room-card.trangthai-khac .room-status { background: var(--muted-bg); color: var(--muted-text); }

        /* Ô CHƯA CÓ PHÒNG (chỉ dùng cho quản lý) */
        .empty-slot {
            min-height: 132px;
            width: 100%;
            margin-left: 0;
            border-radius: 10px;
            border: 1.5px dashed #D8C7B4;
            background: #FBF8F3;
            padding: 12px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 6px;
            color: #9A8672;
            font-family: var(--font-1);
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .empty-slot:hover {
            border-color: var(--sand-500);
            background: var(--sand-100);
            color: var(--espresso-800);
            transform: none;
            box-shadow: none;
        }
        .empty-slot.is-dimmed {
            opacity: 0.35;
        }
        .plus-circle {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            border: 1.5px solid #D3BFA9;
            background: #FFFFFF;
            color: var(--espresso-800);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: 500;
            line-height: 1;
            transition: all 0.2s ease;
        }
        .empty-slot:hover .plus-circle {
            background: var(--espresso-800);
            border-color: var(--espresso-800);
            color: #FFFFFF;
            transform: scale(1.06);
        }
        .empty-title {
            font-size: 12px;
            font-weight: 600;
        }
        .empty-suggest {
            font-size: 10.5px;
            font-weight: 500;
            color: #B09B85;
        }

        /* TẦNG TRỆT / SẢNH LỄ TÂN */
        .lobby-row {
            display: grid;
            grid-template-columns: 126px 1fr;
            min-height: 66px;
            background: linear-gradient(180deg, #F5EFE7 0%, #EAE0D3 100%);
        }
        .lobby-side {
            background: #1B130E;
            color: var(--sand-400);
            border-right: 4px solid var(--sand-500);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: var(--font-2);
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 0.16em;
            text-transform: uppercase;
        }
        .lobby-main {
            display: flex;
            align-items: flex-end;
            justify-content: center;
            gap: 28px;
            padding: 12px 20px 0;
        }
        .lobby-door {
            width: 82px;
            height: 46px;
            border-radius: 42px 42px 0 0;
            background: linear-gradient(180deg, #3A2A1F 0%, #241912 100%);
            border: 3px solid var(--sand-500);
            border-bottom: none;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .lobby-door::after {
            content: "";
            width: 2px;
            height: 100%;
            background: rgba(201, 165, 142, 0.52);
        }
        .lobby-caption {
            padding-bottom: 15px;
            font-size: 11.5px;
            font-weight: 700;
            letter-spacing: 0.14em;
            text-transform: uppercase;
            color: #4F3A2A;
        }
        .ground-base {
            height: 10px;
            margin: 0 -16px;
            border-radius: 999px;
            background: #16100C;
        }

        /* ===== MODAL THÊM PHÒNG TRỰC TIẾP (không dùng backdrop-filter) ===== */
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
            max-width: 472px;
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
            align-items: center;
            gap: 12px;
            padding: 18px 22px 14px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.08));
            background: var(--sand-50, #FAF7F2);
        }
        .ynwa-modal__icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: var(--sand-100, #F4EDE4);
            color: var(--espresso-800, #2E2219);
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
            margin: 0 0 2px;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 16px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .ynwa-modal__titles p {
            margin: 0;
            font-size: 12.5px;
            color: var(--text-muted, #76695E);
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
            padding: 20px 22px;
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        .modal-err-box {
            padding: 10px 12px;
            border-radius: 10px;
            background: #FFF6F5;
            border: 1px solid #F3C4BF;
            border-left: 3.5px solid #D92D20;
            color: #912018;
            font-size: 13px;
            font-weight: 500;
            line-height: 1.45;
        }
        .modal-err-box a {
            color: #912018;
            font-weight: 700;
            text-decoration: underline;
        }
        .form-row-2 {
            display: grid;
            grid-template-columns: 1.2fr 0.8fr;
            gap: 12px;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }
        .form-field label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-800, #2E2219);
        }
        .form-field input,
        .form-field select {
            width: 100%;
            height: 42px;
            padding: 0 13px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 14px;
            background: #FCFAF7;
            color: var(--espresso-900, #1F1712);
            outline: none;
            box-sizing: border-box;
            transition: var(--transition, all 0.22s ease);
        }
        .form-field input:focus,
        .form-field select:focus {
            background: #FFFFFF;
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }
        .form-field input.is-invalid,
        .form-field select.is-invalid {
            border-color: #DC2626;
            background: #FFF9F9;
        }
        .form-field input.is-invalid:focus,
        .form-field select.is-invalid:focus {
            border-color: #DC2626;
            box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.14);
        }
        .field-hint {
            font-size: 11.8px;
            color: var(--text-muted, #76695E);
            line-height: 1.35;
        }
        .field-hint.is-err {
            color: #B42318;
            font-weight: 600;
        }
        .field-hint.is-ok {
            color: #166534;
            font-weight: 600;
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
        .btn-primary-ynwa,
        a.btn-primary-ynwa,
        a.btn-primary-ynwa:link,
        a.btn-primary-ynwa:visited {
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
        .btn-primary-ynwa:hover:not(:disabled),
        a.btn-primary-ynwa:hover {
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }
        .btn-primary-ynwa:disabled {
            opacity: 0.65;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        .btn-outline-ynwa,
        a.btn-outline-ynwa,
        a.btn-outline-ynwa:link,
        a.btn-outline-ynwa:visited {
            height: 38px;
            padding: 0 16px;
            margin-left: 0;
            border-radius: 10px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: #FFFFFF;
            color: var(--espresso-800, #2E2219);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            text-decoration: none;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition, all 0.22s ease);
        }
        .btn-outline-ynwa:hover:not(:disabled),
        a.btn-outline-ynwa:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            text-decoration: none;
            transform: none;
            box-shadow: none;
        }
        .btn-outline-ynwa:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        /* ===== POPUP XEM THIẾT BỊ TỪNG PHÒNG (NỀN TỐI + LÀM MỜ) ===== */
        .ynwa-equip-backdrop {
            position: fixed;
            inset: 0;
            z-index: 1250;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            background: rgba(20, 14, 10, 0.56);
            backdrop-filter: blur(4px);
            -webkit-backdrop-filter: blur(4px);
            opacity: 0;
            visibility: hidden;
            pointer-events: none;
            transition: opacity 0.2s ease, visibility 0.2s ease;
        }
        .ynwa-equip-backdrop.is-open {
            opacity: 1;
            visibility: visible;
            pointer-events: auto;
        }
        .ynwa-equip-modal {
            box-sizing: border-box;
            width: 100%;
            max-width: 680px;
            max-height: calc(100vh - 48px);
            background: #FFFFFF;
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 18px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            box-shadow: 0 26px 60px rgba(18, 12, 8, 0.34);
            transform: translateY(12px) scale(0.96);
            transition: transform 0.24s cubic-bezier(0.22, 1, 0.36, 1);
        }
        .ynwa-equip-backdrop.is-open .ynwa-equip-modal {
            transform: translateY(0) scale(1);
        }
        .ynwa-equip-body {
            padding: 18px 22px 20px;
            overflow-y: auto;
            flex: 1 1 auto;
            min-height: 120px;
        }
        .equip-head-meta {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }
        .equip-room-pill {
            display: inline-flex;
            align-items: center;
            padding: 2px 9px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 700;
        }
        .equip-room-pill.trangthai-trong { background: var(--ok-bg, #E6F6EC); color: var(--ok-text, #166534); }
        .equip-room-pill.trangthai-dango { background: var(--info-bg, #E8F1FD); color: var(--info-text, #1D4ED8); }
        .equip-room-pill.trangthai-dondep { background: var(--clean-bg, #F3E8FF); color: var(--clean-text, #6B21A8); }
        .equip-room-pill.trangthai-baotri { background: var(--err-bg, #FCEAEA); color: var(--err-text, #B91C1C); }
        .equip-room-pill.trangthai-khac { background: var(--muted-bg, #F1ECE6); color: var(--muted-text, #5C5249); }

        .equip-summary-row {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-bottom: 14px;
        }
        .equip-chip {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px 11px;
            border-radius: 999px;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            font-size: 12px;
            font-weight: 600;
            color: var(--espresso-800, #2E2219);
        }
        .equip-chip--ok { background: #E6F6EC; border-color: #B8E3C8; color: #166534; }
        .equip-chip--err { background: #FCEAEA; border-color: #F3C4BF; color: #B91C1C; }
        .equip-chip--warn { background: #FEF5DC; border-color: #F4DC9A; color: #92400E; }

        .equip-table-wrap {
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 12px;
            overflow-x: auto;
        }
        .equip-modal-table {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
            font-size: 13.5px;
        }
        .equip-modal-table th {
            background: var(--sand-50, #FAF7F2);
            color: var(--text-muted, #76695E);
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            text-align: left;
            padding: 10px 13px;
            border-bottom: 1px solid var(--sand-200, #EADBCB);
            white-space: nowrap;
        }
        .equip-modal-table td {
            padding: 11px 13px;
            border-bottom: 1px solid rgba(31, 23, 18, 0.07);
            color: var(--espresso-900, #1F1712);
            vertical-align: middle;
        }
        .equip-modal-table tbody tr:last-child td {
            border-bottom: none;
        }
        .equip-modal-table tbody tr:hover {
            background: #FCF9F4;
        }
        .equip-modal-table .col-qty {
            text-align: center;
            font-weight: 700;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .badge-loai-sm {
            display: inline-flex;
            padding: 3px 9px;
            border-radius: 999px;
            background: var(--sand-100, #F4EDE4);
            border: 1px solid var(--sand-200, #EADBCB);
            color: var(--espresso-800, #2E2219);
            font-size: 11.8px;
            font-weight: 600;
            white-space: nowrap;
        }
        .eq-status-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 3px 10px;
            border-radius: 999px;
            font-size: 11.8px;
            font-weight: 700;
            white-space: nowrap;
        }
        .eq-status-badge::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
        }
        .eq-status--tot { background: #E6F6EC; color: #166534; }
        .eq-status--hong { background: #FCEAEA; color: #B91C1C; }
        .eq-status--sua { background: #FEF5DC; color: #92400E; }

        .equip-loading {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 12px;
            padding: 34px 16px;
            color: var(--text-muted, #76695E);
            font-size: 13.5px;
        }
        .equip-spinner {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            border: 3px solid var(--sand-200, #EADBCB);
            border-top-color: var(--sand-500, #B68D65);
            animation: ynwaEquipSpin 0.8s linear infinite;
        }
        @keyframes ynwaEquipSpin {
            to { transform: rotate(360deg); }
        }
        .equip-empty-state {
            padding: 28px 18px;
            border-radius: 12px;
            background: var(--sand-50, #FAF7F2);
            border: 1.5px dashed var(--sand-300, #DCC1AA);
            text-align: center;
            color: var(--text-muted, #76695E);
            font-size: 13.5px;
        }
        .equip-note-cell {
            color: var(--text-muted, #76695E);
            font-size: 12.8px;
            max-width: 210px;
            word-break: break-word;
        }
        .ynwa-equip-foot {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            flex-wrap: wrap;
            padding: 13px 22px 16px;
            background: #FCFAF7;
            border-top: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.08));
        }

        @media (max-width: 520px) {
            .form-row-2 {
                grid-template-columns: 1fr;
            }
            .ynwa-modal__foot,
            .ynwa-equip-foot {
                flex-direction: column-reverse;
                align-items: stretch;
            }
            .ynwa-modal__foot button,
            .ynwa-equip-foot button,
            .ynwa-equip-foot a {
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
            <h2>Sơ đồ phòng</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <c:choose><c:when test="${sessionScope.user.vaiTro == 'QUAN_LY'}">Quản lý</c:when><c:when test="${sessionScope.user.vaiTro == 'LE_TAN'}">Lễ tân</c:when><c:when test="${sessionScope.user.vaiTro == 'KHACH_HANG'}">Khách hàng</c:when><c:otherwise>Không xác định</c:otherwise></c:choose></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty flashLoi and not flashMoModal}">
                <div id="hopCanhBaoLoi" class="ynwa-alert alert-box--error" role="alert">
                    <span class="ynwa-alert__icon" aria-hidden="true">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                    </span>
                    <div class="ynwa-alert__body">
                        <div class="ynwa-alert__title">Không thể thực hiện thao tác</div>
                        <div class="ynwa-alert__text"><c:out value="${flashLoi}"/></div>
                    </div>
                    <button type="button" class="ynwa-alert__close" aria-label="Đóng thông báo" onclick="dongCanhBao('hopCanhBaoLoi')">&times;</button>
                </div>
            </c:if>

            <c:if test="${not empty flashOk}">
                <div id="hopCanhBaoOk" class="ynwa-alert alert-box--success" role="status">
                    <span class="ynwa-alert__icon" aria-hidden="true">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>
                    </span>
                    <div class="ynwa-alert__body">
                        <div class="ynwa-alert__title">Thành công</div>
                        <div class="ynwa-alert__text"><c:out value="${flashOk}"/></div>
                    </div>
                    <button type="button" class="ynwa-alert__close" aria-label="Đóng thông báo" onclick="dongCanhBao('hopCanhBaoOk')">&times;</button>
                </div>
            </c:if>

            <div class="panel" style="padding: 16px 22px;">
                <div class="toolbar-row">
                    <div class="filter-bar">
                        <button type="button" class="filter-chip active" onclick="locPhong('all', this)">Tất cả</button>
                        <button type="button" class="filter-chip" onclick="locPhong('trangthai-trong', this)">
                            <span class="dot dot-trong"></span> Trống
                        </button>
                        <button type="button" class="filter-chip" onclick="locPhong('trangthai-dango', this)">
                            <span class="dot dot-dango"></span> Đang ở / đang dùng
                        </button>
                        <button type="button" class="filter-chip" onclick="locPhong('trangthai-dondep', this)">
                            <span class="dot dot-dondep"></span> Đang dọn dẹp
                        </button>
                        <button type="button" class="filter-chip" onclick="locPhong('trangthai-baotri', this)">
                            <span class="dot dot-baotri"></span> Bảo trì
                        </button>
                    </div>

                    <% if (quanLy) { %>
                    <div class="slot-ctrl" title="Số ô tối thiểu mỗi tầng trên mặt cắt">
                        <span>Ô / tầng</span>
                        <button type="button" class="slot-btn" onclick="doiSoO(-1)" aria-label="Giảm số ô">&minus;</button>
                        <span class="slot-val" id="slotValText">4</span>
                        <button type="button" class="slot-btn" onclick="doiSoO(1)" aria-label="Tăng số ô">+</button>
                    </div>
                    <% } %>
                </div>
            </div>

            <c:if test="${empty dsNhom}">
                <div class="panel" style="text-align: center; color: var(--text-muted); padding: 42px;">
                    Chưa có phòng nào trong hệ thống.
                </div>
            </c:if>

            <c:if test="${not empty dsNhom}">
                <div class="building-scroll">
                    <div class="building-wrap">
                        <div class="building-roof">
                            <span class="roof-brand">You'll Never Walk Alone &bull; Hotel</span>
                            <span class="roof-summary" id="roofSummary"></span>
                        </div>

                        <div class="building-body" id="buildingBody"
                             data-highlight-room="<c:out value='${flashPhongMoi}'/>">
                            <c:forEach var="nhom" items="${dsNhom}">
                                <div class="floor-row floor-group"
                                     data-floor-name="<c:out value='${nhom.ten}'/>"
                                     data-room-count="${nhom.soPhong}">
                                    <div class="floor-label-col">
                                        <div class="floor-name"><c:out value="${nhom.ten}"/></div>
                                        <div class="floor-count">${nhom.soPhong} phòng</div>
                                        <div class="floor-stair-icon" title="Trục cầu thang">
                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                                <path d="M4 18h4v-4h4v-4h4V6h4"/>
                                            </svg>
                                        </div>
                                    </div>

                                    <div class="floor-rooms">
                                        <c:forEach var="p" items="${nhom.dsPhong}">
                                            <div class="room-card ${p.lopCss}"
                                                 data-status="${p.lopCss}"
                                                 data-room-num="<c:out value='${p.soPhong}'/>"
                                                 data-room-type="<c:out value='${p.tenLoai}'/>"
                                                 data-status-label="<c:out value='${p.trangThaiHienThi}'/>">
                                                <div class="room-head">
                                                    <div class="room-num"><c:out value="${p.soPhong}"/></div>
                                                    <div class="room-type"><c:out value="${p.tenLoai}"/></div>
                                                </div>
                                                <span class="room-status"><c:out value="${p.trangThaiHienThi}"/></span>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <div class="lobby-row">
                            <div class="lobby-side">Trệt</div>
                            <div class="lobby-main">
                                <span class="lobby-caption">Lễ tân</span>
                                <div class="lobby-door" title="Lối vào chính"></div>
                                <span class="lobby-caption">Sảnh đón khách</span>
                            </div>
                        </div>

                        <div class="ground-base"></div>
                    </div>
                </div>
            </c:if>
        </div>
    </div>

</div>

<% if (quanLy) { %>
<!-- POPUP XEM THIẾT BỊ TỪNG PHÒNG -->
<div id="roomEquipModal" class="ynwa-equip-backdrop" role="dialog" aria-modal="true"
     aria-labelledby="equipModalTitle" aria-hidden="true">
    <div class="ynwa-equip-modal">
        <div class="ynwa-modal__head">
            <span class="ynwa-modal__icon" aria-hidden="true">
                <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/>
                    <polyline points="3.27 6.96 12 12.01 20.73 6.96"/>
                    <line x1="12" y1="22.08" x2="12" y2="12"/>
                </svg>
            </span>
            <div class="ynwa-modal__titles">
                <div class="equip-head-meta">
                    <h4 id="equipModalTitle">Thiết bị phòng</h4>
                    <span id="equipModalStatusPill" class="equip-room-pill trangthai-khac" style="display:none;"></span>
                </div>
                <p id="equipModalSub">Danh sách thiết bị hiện có trong phòng.</p>
            </div>
            <button type="button" class="ynwa-modal__close" onclick="dongModalThietBi()" aria-label="Đóng">&times;</button>
        </div>

        <div class="ynwa-equip-body" id="equipModalBody"></div>

        <div class="ynwa-equip-foot">
            <button type="button" class="btn-outline-ynwa" onclick="dongModalThietBi()">Đóng</button>
            <a href="#" id="equipManageLink" class="btn-primary-ynwa" style="display:none;">
                Quản lý / Sửa thiết bị
            </a>
        </div>
    </div>
</div>

<!-- POPUP THÊM PHÒNG TRỰC TIẾP -->
<div id="addSlotModal" class="ynwa-modal-backdrop" role="dialog" aria-modal="true"
     aria-labelledby="modalFloorTitle" aria-hidden="true"
     data-auto-open="${flashMoModal ? 'true' : 'false'}"
     data-has-types="${not empty dsLoaiPhong ? 'true' : 'false'}"
     data-init-ten-tang="<c:out value='${flashTenTang}'/>"
     data-init-so-phong="<c:out value='${flashSoPhong}'/>"
     data-init-tang="<c:out value='${flashTang}'/>"
     data-init-loai-id="<c:out value='${flashLoaiPhongId}'/>"
     data-init-loi="<c:out value='${flashMoModal ? flashLoi : ""}'/>">
    <div class="ynwa-modal">
        <div class="ynwa-modal__head">
            <span class="ynwa-modal__icon" aria-hidden="true">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M2 18v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5"/>
                    <path d="M4 11V7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v4"/>
                    <path d="M2 16h20"/>
                </svg>
            </span>
            <div class="ynwa-modal__titles">
                <h4 id="modalFloorTitle">Thêm phòng mới</h4>
                <p id="modalFloorSub">Điền thông tin để thêm trực tiếp vào sơ đồ.</p>
            </div>
            <button type="button" class="ynwa-modal__close" onclick="dongModal()" aria-label="Đóng">&times;</button>
        </div>

        <form id="formThemPhongNhanh" method="post" action="<%= ctx %>/quanly/phong" novalidate>
            <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
            <input type="hidden" name="action" value="luu">
            <input type="hidden" name="redirect" value="sodophong">
            <input type="hidden" name="tenTang" id="modalTenTangHidden" value="">

            <div class="ynwa-modal__body">
                <div id="modalAddLoi" class="modal-err-box" style="display:none;" role="alert"></div>

                <c:if test="${empty dsLoaiPhong}">
                    <div class="modal-err-box" role="alert">
                        Chưa có loại phòng nào trong hệ thống. Vui lòng tạo loại phòng tại
                        <a href="<%= ctx %>/quanly/loaiphong">Quản lý loại phòng</a> trước.
                    </div>
                </c:if>

                <div class="form-row-2">
                    <div class="form-field">
                        <label for="addSoPhong">Số phòng *</label>
                        <input type="text" id="addSoPhong" name="soPhong" placeholder="VD: 303, H03..." autocomplete="off" required>
                        <span id="addSoPhongHint" class="field-hint">Mã phòng hiển thị trên sơ đồ</span>
                    </div>

                    <div class="form-field">
                        <label for="addTang">Tầng</label>
                        <input type="number" id="addTang" name="tang" min="0" step="1" placeholder="VD: 3">
                        <span id="addTangHint" class="field-hint">Để trống nếu là phòng họp</span>
                    </div>
                </div>

                <div class="form-field">
                    <label for="addLoaiPhong">Loại phòng *</label>
                    <select id="addLoaiPhong" name="loaiPhongId" required>
                        <option value="">-- Chọn loại phòng --</option>
                        <c:forEach var="lp" items="${dsLoaiPhong}">
                            <option value="${lp.id}" data-ten-loai="<c:out value='${lp.tenLoai}'/>">
                                <c:out value="${lp.tenLoai}"/> (<fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> đ)
                            </option>
                        </c:forEach>
                    </select>
                    <span id="addLoaiHint" class="field-hint">Chọn loại phòng và đơn giá áp dụng</span>
                </div>
            </div>

            <div class="ynwa-modal__foot">
                <button type="button" id="btnHuyThemPhong" class="btn-outline-ynwa" onclick="dongModal()">Hủy</button>
                <button type="submit" id="btnLuuThemPhong" class="btn-primary-ynwa" ${empty dsLoaiPhong ? 'disabled' : ''}>Lưu phòng</button>
            </div>
        </form>
    </div>
</div>
<% } %>

<script>
    var IS_QUAN_LY = <%= quanLy %>;
    var CTX = '<%= ctx.replace("\\", "\\\\").replace("'", "\\'") %>';
    var ROOM_ID_MAP = {
<%
    if (quanLy) {
        boolean firstEntry = true;
        for (Map.Entry<String, Integer> entry : mapPhongId.entrySet()) {
            String keyEsc = entry.getKey()
                    .replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\r", "")
                    .replace("\n", "")
                    .replace("<", "\\u003c");
            if (!firstEntry) out.print(",");
            out.print("\"" + keyEsc + "\":" + entry.getValue());
            firstEntry = false;
        }
    }
%>
    };

    var STORAGE_KEY = 'ynwa_floor_slots';
    var DEFAULT_SLOTS = 4;
    var MIN_SLOTS = 2;
    var MAX_SLOTS = 8;

    var activeFilter = 'all';
    var globalUsedMap = {};
    var nutMoModalAdd = null;
    var dangGuiAdd = false;

    var nutMoModalEquip = null;
    var equipReqSeq = 0;

    var slotsPerFloor = DEFAULT_SLOTS;
    try {
        var saved = parseInt(localStorage.getItem(STORAGE_KEY), 10);
        if (!isNaN(saved) && saved >= MIN_SLOTS && saved <= MAX_SLOTS) {
            slotsPerFloor = saved;
        }
    } catch (e) {}

    function dongCanhBao(id) {
        var el = document.getElementById(id);
        if (!el) return;
        el.classList.add('is-closing');
        setTimeout(function () { el.style.display = 'none'; }, 200);
    }

    function laySoTang(tenTang) {
        var m = String(tenTang || '').match(/\d+/);
        return m ? parseInt(m[0], 10) : null;
    }

    function layMauTrangThai(statusClass) {
        if (statusClass === 'trangthai-trong') return '#16A34A';
        if (statusClass === 'trangthai-dango') return '#2563EB';
        if (statusClass === 'trangthai-dondep') return '#7C3AED';
        if (statusClass === 'trangthai-baotri') return '#DC2626';
        return '#B68D65';
    }

    function ganIconGiuong() {
        var cards = document.querySelectorAll('.room-card');
        for (var i = 0; i < cards.length; i++) {
            if (cards[i].querySelector('.room-bed-bg')) continue;
            var loai = (cards[i].getAttribute('data-room-type') || '').toLowerCase();
            var color = layMauTrangThai(cards[i].getAttribute('data-status'));
            var svg = '';

            if (loai.indexOf('họp') !== -1 || loai.indexOf('hop') !== -1 || loai.indexOf('meeting') !== -1) {
                svg = '<svg class="room-bed-bg" width="54" height="36" viewBox="0 0 54 36" fill="none" stroke="' + color + '" stroke-width="2">'
                    + '<rect x="11" y="10" width="32" height="16" rx="4"/>'
                    + '<path d="M18 6v4M27 6v4M36 6v4M18 26v4M27 26v4M36 26v4M6 15v6M48 15v6"/></svg>';
            } else if (loai.indexOf('gia đình') !== -1 || loai.indexOf('family') !== -1) {
                svg = '<svg class="room-bed-bg" width="58" height="36" viewBox="0 0 58 36" fill="none" stroke="' + color + '" stroke-width="2">'
                    + '<rect x="2" y="16" width="32" height="14" rx="2"/><rect x="5" y="10" width="11" height="6" rx="1.5"/>'
                    + '<rect x="20" y="10" width="11" height="6" rx="1.5"/><rect x="38" y="18" width="18" height="12" rx="2"/>'
                    + '<rect x="41" y="12" width="12" height="6" rx="1.5"/><path d="M2 30v4M34 30v4M38 30v4M56 30v4"/></svg>';
            } else if (loai.indexOf('đôi') !== -1 || loai.indexOf('double') !== -1 || loai.indexOf('twin') !== -1) {
                svg = '<svg class="room-bed-bg" width="46" height="34" viewBox="0 0 46 34" fill="none" stroke="' + color + '" stroke-width="2">'
                    + '<rect x="3" y="15" width="40" height="13" rx="2"/><rect x="7" y="9" width="14" height="6" rx="1.5"/>'
                    + '<rect x="25" y="9" width="14" height="6" rx="1.5"/><path d="M3 28v4M43 28v4"/></svg>';
            } else {
                svg = '<svg class="room-bed-bg" width="40" height="34" viewBox="0 0 40 34" fill="none" stroke="' + color + '" stroke-width="2">'
                    + '<rect x="5" y="15" width="30" height="13" rx="2"/><rect x="11" y="9" width="18" height="6" rx="1.5"/>'
                    + '<path d="M5 28v4M35 28v4"/></svg>';
            }
            cards[i].insertAdjacentHTML('beforeend', svg);
        }
    }

    function ganSuKienXemThietBi() {
        if (!IS_QUAN_LY) return;
        var cards = document.querySelectorAll('.room-card');
        for (var i = 0; i < cards.length; i++) {
            var card = cards[i];
            if (card.dataset.equipBound === '1') continue;
            card.dataset.equipBound = '1';

            var roomNum = (card.getAttribute('data-room-num') || '').trim();
            card.classList.add('is-clickable');
            card.setAttribute('tabindex', '0');
            card.setAttribute('role', 'button');
            card.setAttribute('aria-label', 'Xem thiết bị phòng ' + roomNum);
            card.setAttribute('title', 'Bấm để xem thiết bị phòng ' + roomNum);

            var cue = document.createElement('span');
            cue.className = 'room-equip-cue';
            cue.textContent = 'Thiết bị \u2192';
            card.appendChild(cue);

            (function (el) {
                el.addEventListener('click', function () {
                    moModalThietBi(el);
                });
                el.addEventListener('keydown', function (e) {
                    if (e.key === 'Enter' || e.key === ' ') {
                        e.preventDefault();
                        moModalThietBi(el);
                    }
                });
            })(card);
        }
    }

    function taoPhanTu(tag, cls, text) {
        var el = document.createElement(tag);
        if (cls) el.className = cls;
        if (text !== undefined && text !== null) el.textContent = text;
        return el;
    }

    function taoHopLoiEquip(msg) {
        return taoPhanTu('div', 'modal-err-box', msg);
    }

    function capNhatTrangThaiKhoaCuon() {
        var m1 = document.getElementById('roomEquipModal');
        var m2 = document.getElementById('addSlotModal');
        var openAny = (m1 && m1.classList.contains('is-open')) || (m2 && m2.classList.contains('is-open'));
        document.body.style.overflow = openAny ? 'hidden' : '';
    }

    function moModalThietBi(cardEl) {
        var modal = document.getElementById('roomEquipModal');
        var body = document.getElementById('equipModalBody');
        var titleEl = document.getElementById('equipModalTitle');
        var subEl = document.getElementById('equipModalSub');
        var pillEl = document.getElementById('equipModalStatusPill');
        var manageLink = document.getElementById('equipManageLink');
        if (!modal || !body || !cardEl) return;

        nutMoModalEquip = cardEl;
        var roomNum = (cardEl.getAttribute('data-room-num') || '').trim();
        var roomType = (cardEl.getAttribute('data-room-type') || '').trim();
        var statusClass = (cardEl.getAttribute('data-status') || 'trangthai-khac').trim();
        var statusLabel = (cardEl.getAttribute('data-status-label') || '').trim();

        titleEl.textContent = 'Thiết bị phòng ' + roomNum;
        subEl.textContent = roomType ? ('Loại phòng: ' + roomType) : 'Danh sách thiết bị hiện có trong phòng.';
        if (statusLabel) {
            pillEl.className = 'equip-room-pill ' + statusClass;
            pillEl.textContent = statusLabel;
            pillEl.style.display = 'inline-flex';
        } else {
            pillEl.style.display = 'none';
        }

        var phongId = ROOM_ID_MAP[roomNum.toUpperCase()];
        if (!phongId) {
            manageLink.style.display = 'none';
            body.innerHTML = '';
            body.appendChild(taoHopLoiEquip('Không tìm thấy mã phòng ' + roomNum + ' trong cơ sở dữ liệu. Vui lòng tải lại trang.'));
            modal.classList.add('is-open');
            modal.setAttribute('aria-hidden', 'false');
            capNhatTrangThaiKhoaCuon();
            return;
        }

        manageLink.href = CTX + '/quanly/phongthietbi?phongId=' + encodeURIComponent(phongId);
        manageLink.style.display = 'inline-flex';

        body.innerHTML = '';
        var loadBox = taoPhanTu('div', 'equip-loading');
        loadBox.appendChild(taoPhanTu('div', 'equip-spinner'));
        loadBox.appendChild(taoPhanTu('span', '', 'Đang tải thiết bị phòng ' + roomNum + '...'));
        body.appendChild(loadBox);

        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        capNhatTrangThaiKhoaCuon();

        var mySeq = ++equipReqSeq;
        fetch(CTX + '/quanly/phongthietbi?phongId=' + encodeURIComponent(phongId), {
            credentials: 'same-origin',
            cache: 'no-store'
        })
            .then(function (res) {
                if (!res.ok) {
                    throw new Error('Không tải được danh sách thiết bị (HTTP ' + res.status + ').');
                }
                if (res.redirected && res.url && res.url.indexOf('/login') !== -1) {
                    throw new Error('Phiên đăng nhập đã hết hạn. Vui lòng tải lại trang và đăng nhập lại.');
                }
                return res.text();
            })
            .then(function (html) {
                if (mySeq !== equipReqSeq) return;
                hienThiThietBiTuHtml(html, body, roomNum);
            })
            .catch(function (err) {
                if (mySeq !== equipReqSeq) return;
                body.innerHTML = '';
                body.appendChild(taoHopLoiEquip(err && err.message ? err.message : 'Có lỗi khi tải thiết bị phòng.'));
            });
    }

    function hienThiThietBiTuHtml(html, bodyEl, roomNum) {
        var doc = new DOMParser().parseFromString(html, 'text/html');
        bodyEl.innerHTML = '';

        var errBox = doc.querySelector('.alert-box--error');
        if (errBox && (errBox.textContent || '').trim()) {
            bodyEl.appendChild(taoHopLoiEquip(errBox.textContent.trim()));
        }

        var table = doc.querySelector('.table-responsive table') || doc.querySelector('table');
        if (!table) {
            if (!errBox) {
                bodyEl.appendChild(taoHopLoiEquip('Không đọc được danh sách thiết bị của phòng ' + roomNum + '.'));
            }
            return;
        }

        var trs = table.querySelectorAll('tbody tr');
        var items = [];
        var tongSL = 0;
        var demTot = 0;
        var demHong = 0;
        var demSua = 0;

        for (var i = 0; i < trs.length; i++) {
            var tr = trs[i];
            if (tr.querySelector('td.empty')) continue;
            var tds = tr.querySelectorAll('td');
            if (tds.length < 3) continue;

            var ten = (tds[0].textContent || '').trim();
            var loaiRaw = (tds[1].textContent || '').trim();
            var loai = (loaiRaw === '-' ? '' : loaiRaw);

            var slInp = tds[2].querySelector('input[name="soLuong"]');
            var slRaw = slInp ? (slInp.getAttribute('value') || slInp.value || '0') : '0';
            var soLuong = parseInt(slRaw, 10);
            if (isNaN(soLuong)) soLuong = 0;

            var ttSel = tds[2].querySelector('select[name="tinhTrang"]');
            var ttVal = '';
            if (ttSel) {
                var selOpt = ttSel.querySelector('option[selected]');
                ttVal = selOpt ? selOpt.value : ttSel.value;
            }

            var gcInp = tds[2].querySelector('input[name="ghiChu"]');
            var ghiChu = gcInp ? (gcInp.getAttribute('value') || gcInp.value || '').trim() : '';

            var ttText = 'Tốt';
            var ttCls = 'eq-status--tot';
            if (ttVal === 'HONG') {
                ttText = 'Hỏng';
                ttCls = 'eq-status--hong';
                demHong += soLuong;
            } else if (ttVal === 'DANG_SUA') {
                ttText = 'Đang sửa';
                ttCls = 'eq-status--sua';
                demSua += soLuong;
            } else {
                demTot += soLuong;
            }

            tongSL += soLuong;
            items.push({
                ten: ten,
                loai: loai,
                soLuong: soLuong,
                ttText: ttText,
                ttCls: ttCls,
                ghiChu: ghiChu
            });
        }

        if (items.length === 0) {
            bodyEl.appendChild(taoPhanTu('div', 'equip-empty-state', 'Phòng ' + roomNum + ' hiện chưa có thiết bị nào. Bấm "Quản lý / Sửa thiết bị" bên dưới để thêm.'));
            return;
        }

        var sumRow = taoPhanTu('div', 'equip-summary-row');
        sumRow.appendChild(taoPhanTu('span', 'equip-chip', items.length + ' loại thiết bị'));
        sumRow.appendChild(taoPhanTu('span', 'equip-chip', 'Tổng SL: ' + tongSL));
        if (demTot > 0) sumRow.appendChild(taoPhanTu('span', 'equip-chip equip-chip--ok', 'Tốt: ' + demTot));
        if (demHong > 0) sumRow.appendChild(taoPhanTu('span', 'equip-chip equip-chip--err', 'Hỏng: ' + demHong));
        if (demSua > 0) sumRow.appendChild(taoPhanTu('span', 'equip-chip equip-chip--warn', 'Đang sửa: ' + demSua));
        bodyEl.appendChild(sumRow);

        var wrap = taoPhanTu('div', 'equip-table-wrap');
        var tbl = taoPhanTu('table', 'equip-modal-table');
        var thead = document.createElement('thead');
        var htr = document.createElement('tr');
        htr.appendChild(taoPhanTu('th', '', 'Thiết bị'));
        htr.appendChild(taoPhanTu('th', '', 'Loại'));
        htr.appendChild(taoPhanTu('th', 'col-qty', 'SL'));
        htr.appendChild(taoPhanTu('th', '', 'Tình trạng'));
        htr.appendChild(taoPhanTu('th', '', 'Ghi chú'));
        thead.appendChild(htr);
        tbl.appendChild(thead);

        var tbody = document.createElement('tbody');
        for (var j = 0; j < items.length; j++) {
            var it = items[j];
            var row = document.createElement('tr');

            var tdTen = document.createElement('td');
            tdTen.appendChild(taoPhanTu('strong', '', it.ten));
            row.appendChild(tdTen);

            var tdLoai = document.createElement('td');
            if (it.loai) {
                tdLoai.appendChild(taoPhanTu('span', 'badge-loai-sm', it.loai));
            } else {
                tdLoai.textContent = '-';
            }
            row.appendChild(tdLoai);

            row.appendChild(taoPhanTu('td', 'col-qty', String(it.soLuong)));

            var tdTt = document.createElement('td');
            tdTt.appendChild(taoPhanTu('span', 'eq-status-badge ' + it.ttCls, it.ttText));
            row.appendChild(tdTt);

            row.appendChild(taoPhanTu('td', 'equip-note-cell', it.ghiChu || '-'));
            tbody.appendChild(row);
        }
        tbl.appendChild(tbody);
        wrap.appendChild(tbl);
        bodyEl.appendChild(wrap);
    }

    function dongModalThietBi() {
        var modal = document.getElementById('roomEquipModal');
        if (!modal) return;
        equipReqSeq++;
        modal.classList.remove('is-open');
        modal.setAttribute('aria-hidden', 'true');
        capNhatTrangThaiKhoaCuon();
        var nutCu = nutMoModalEquip;
        nutMoModalEquip = null;
        if (nutCu && typeof nutCu.focus === 'function') {
            try { nutCu.focus({ preventScroll: true }); } catch (e) {}
        }
    }

    function padSo(num, width) {
        var s = String(num);
        while (s.length < width) s = '0' + s;
        return s;
    }

    function goiYSoPhong(floorNum, floorName, roomCards, usedMap, offset) {
        var skipped = 0;
        if (floorNum !== null && floorNum > 0) {
            var candidate = floorNum * 100 + 1;
            for (var i = 0; i < 99; i++) {
                var code = String(candidate);
                if (!usedMap[code.toUpperCase()]) {
                    if (skipped === offset) return code;
                    skipped++;
                }
                candidate++;
            }
            return '';
        }

        // Gợi ý theo tiền tố của nhóm không đánh số tầng (VD: H01, H02 -> H03, H04)
        var prefix = '';
        var width = 2;
        for (var j = 0; j < roomCards.length; j++) {
            var raw = (roomCards[j].getAttribute('data-room-num') || '').trim();
            var match = raw.match(/^([A-Za-z]+)(\d+)$/);
            if (match) {
                prefix = match[1].toUpperCase();
                if (match[2].length > width) width = match[2].length;
                break;
            }
        }
        if (!prefix) {
            var lowerName = String(floorName || '').toLowerCase();
            if (lowerName.indexOf('họp') !== -1 || lowerName.indexOf('hop') !== -1) {
                prefix = 'H';
                width = 2;
            } else {
                return '';
            }
        }
        for (var n = 1; n <= 99; n++) {
            var codeP = prefix + padSo(n, width);
            if (!usedMap[codeP.toUpperCase()]) {
                if (skipped === offset) return codeP;
                skipped++;
            }
        }
        return '';
    }

    function timLoaiPhongGoiY(row) {
        var sel = document.getElementById('addLoaiPhong');
        if (!row || !sel) return null;
        var cards = row.querySelectorAll('.room-card');
        if (cards.length === 0) return null;

        var counts = {};
        var displayNames = {};
        for (var i = 0; i < cards.length; i++) {
            var t = (cards[i].getAttribute('data-room-type') || '').trim();
            if (!t) continue;
            var key = t.toLowerCase();
            counts[key] = (counts[key] || 0) + 1;
            displayNames[key] = t;
        }

        var maxCount = 0;
        var winnerKey = '';
        var isTie = false;
        for (var k in counts) {
            if (!Object.prototype.hasOwnProperty.call(counts, k)) continue;
            if (counts[k] > maxCount) {
                maxCount = counts[k];
                winnerKey = k;
                isTie = false;
            } else if (counts[k] === maxCount) {
                isTie = true;
            }
        }
        if (!winnerKey || isTie) return null;

        for (var o = 0; o < sel.options.length; o++) {
            var opt = sel.options[o];
            var tenLoai = (opt.getAttribute('data-ten-loai') || '').trim().toLowerCase();
            if (tenLoai && tenLoai === winnerKey) {
                return { value: opt.value, label: displayNames[winnerKey] };
            }
        }
        return null;
    }

    function sapXepTangCaoLenTren() {
        var body = document.getElementById('buildingBody');
        if (!body) return;
        var rows = Array.prototype.slice.call(body.querySelectorAll('.floor-row'));
        rows.sort(function (a, b) {
            var na = laySoTang(a.getAttribute('data-floor-name'));
            var nb = laySoTang(b.getAttribute('data-floor-name'));
            if (na === null && nb === null) return 0;
            if (na === null) return 1;
            if (nb === null) return -1;
            return nb - na;
        });
        for (var i = 0; i < rows.length; i++) body.appendChild(rows[i]);
    }

    function veMatCat() {
        var body = document.getElementById('buildingBody');
        if (!body) return;

        var rows = body.querySelectorAll('.floor-row');
        var visibleFloors = 0;
        var maxRooms = 1;
        var totalRooms = 0;
        var totalTrong = 0;
        globalUsedMap = {};

        for (var i = 0; i < rows.length; i++) {
            var cards = rows[i].querySelectorAll('.room-card');
            if (IS_QUAN_LY || cards.length > 0) visibleFloors++;
            if (cards.length > maxRooms) maxRooms = cards.length;
            totalRooms += cards.length;
            for (var j = 0; j < cards.length; j++) {
                if (cards[j].getAttribute('data-status') === 'trangthai-trong') totalTrong++;
                var roomNum = (cards[j].getAttribute('data-room-num') || '').trim();
                if (roomNum) globalUsedMap[roomNum.toUpperCase()] = true;
            }
        }

        var cols = IS_QUAN_LY ? Math.max(slotsPerFloor, maxRooms) : Math.max(1, maxRooms);
        var slotValText = document.getElementById('slotValText');
        if (slotValText) slotValText.textContent = cols;

        var roofSummary = document.getElementById('roofSummary');
        if (roofSummary) {
            roofSummary.textContent = visibleFloors + ' tầng \u2022 ' + totalRooms + ' phòng (' + totalTrong + ' trống)';
        }

        for (var r = 0; r < rows.length; r++) {
            var row = rows[r];
            var floorName = row.getAttribute('data-floor-name') || '';
            var floorNum = laySoTang(floorName);
            var grid = row.querySelector('.floor-rooms');
            if (!grid) continue;

            grid.style.gridTemplateColumns = 'repeat(' + cols + ', minmax(140px, 1fr))';

            var oldSlots = grid.querySelectorAll('.js-empty-slot');
            for (var k = 0; k < oldSlots.length; k++) {
                grid.removeChild(oldSlots[k]);
            }

            var roomCards = grid.querySelectorAll('.room-card');

            if (!IS_QUAN_LY) {
                row.style.display = roomCards.length === 0 ? 'none' : '';
                continue;
            }

            row.style.display = '';
            var emptyCount = cols - roomCards.length;
            for (var e = 0; e < emptyCount; e++) {
                var suggest = goiYSoPhong(floorNum, floorName, roomCards, globalUsedMap, e);
                var btn = document.createElement('button');
                btn.type = 'button';
                btn.className = 'empty-slot js-empty-slot';
                btn.setAttribute('title', 'Thêm phòng vào ' + floorName);
                (function (fn, sg, fnum, rw) {
                    btn.addEventListener('click', function () {
                        moModalThemPhong(fn, sg, fnum, rw, this);
                    });
                })(floorName, suggest, floorNum, row);

                var circle = document.createElement('span');
                circle.className = 'plus-circle';
                circle.textContent = '+';
                btn.appendChild(circle);

                var title = document.createElement('span');
                title.className = 'empty-title';
                title.textContent = 'Thêm phòng';
                btn.appendChild(title);

                if (suggest) {
                    var sub = document.createElement('span');
                    sub.className = 'empty-suggest';
                    sub.textContent = 'Gợi ý: ' + suggest;
                    btn.appendChild(sub);
                }
                grid.appendChild(btn);
            }
        }

        apDungBoLoc(IS_QUAN_LY ? cols : null);
    }

    function apDungBoLoc(cols) {
        var rows = document.querySelectorAll('.floor-row');
        for (var g = 0; g < rows.length; g++) {
            var cards = rows[g].querySelectorAll('.room-card');
            var empties = rows[g].querySelectorAll('.js-empty-slot');
            var matched = 0;
            for (var c = 0; c < cards.length; c++) {
                var ok = (activeFilter === 'all') || (cards[c].getAttribute('data-status') === activeFilter);
                cards[c].classList.toggle('is-dimmed', !ok);
                if (ok) matched++;
            }
            for (var e = 0; e < empties.length; e++) {
                empties[e].classList.toggle('is-dimmed', activeFilter !== 'all');
            }
            var countEl = rows[g].querySelector('.floor-count');
            if (countEl) {
                if (activeFilter === 'all') {
                    countEl.textContent = (IS_QUAN_LY && cols)
                        ? (cards.length + '/' + cols + ' phòng')
                        : (cards.length + ' phòng');
                } else {
                    countEl.textContent = matched + '/' + cards.length + ' khớp';
                }
            }
        }
    }

    function locPhong(status, btn) {
        activeFilter = status;
        var chips = document.querySelectorAll('.filter-chip');
        for (var i = 0; i < chips.length; i++) chips[i].classList.remove('active');
        if (btn) btn.classList.add('active');
        var slotValText = document.getElementById('slotValText');
        var cols = slotValText ? parseInt(slotValText.textContent, 10) : null;
        apDungBoLoc((IS_QUAN_LY && !isNaN(cols)) ? cols : null);
    }

    function doiSoO(delta) {
        if (!IS_QUAN_LY) return;
        var rows = document.querySelectorAll('.floor-row');
        var maxRooms = MIN_SLOTS;
        for (var i = 0; i < rows.length; i++) {
            var len = rows[i].querySelectorAll('.room-card').length;
            if (len > maxRooms) maxRooms = len;
        }
        var next = slotsPerFloor + delta;
        if (next < Math.max(MIN_SLOTS, maxRooms)) next = Math.max(MIN_SLOTS, maxRooms);
        if (next > MAX_SLOTS) next = MAX_SLOTS;
        slotsPerFloor = next;
        try { localStorage.setItem(STORAGE_KEY, String(slotsPerFloor)); } catch (e) {}
        veMatCat();
    }

    function hienLoiModal(msg) {
        var box = document.getElementById('modalAddLoi');
        if (!box) return;
        if (msg) {
            box.textContent = msg;
            box.style.display = 'block';
        } else {
            box.textContent = '';
            box.style.display = 'none';
        }
    }

    function kiemTraTrungSoPhong() {
        var inp = document.getElementById('addSoPhong');
        var hint = document.getElementById('addSoPhongHint');
        if (!inp || !hint) return true;
        var val = (inp.value || '').trim();
        if (!val) {
            inp.classList.remove('is-invalid');
            hint.className = 'field-hint';
            hint.textContent = 'Mã phòng hiển thị trên sơ đồ';
            return true;
        }
        if (globalUsedMap[val.toUpperCase()]) {
            inp.classList.add('is-invalid');
            hint.className = 'field-hint is-err';
            hint.textContent = 'Số phòng ' + val + ' đã tồn tại trên sơ đồ';
            return false;
        }
        inp.classList.remove('is-invalid');
        hint.className = 'field-hint is-ok';
        hint.textContent = 'Số phòng khả dụng';
        return true;
    }

    function moModalThemPhong(floorName, suggest, floorNum, row, btnEl) {
        var modal = document.getElementById('addSlotModal');
        if (!modal) return;
        nutMoModalAdd = btnEl || null;
        dangGuiAdd = false;

        var inpSoPhong = document.getElementById('addSoPhong');
        var inpTang = document.getElementById('addTang');
        var selLoai = document.getElementById('addLoaiPhong');
        var hintTang = document.getElementById('addTangHint');
        var hintLoai = document.getElementById('addLoaiHint');
        var hiddenTenTang = document.getElementById('modalTenTangHidden');
        var btnLuu = document.getElementById('btnLuuThemPhong');
        var btnHuy = document.getElementById('btnHuyThemPhong');
        var hasTypes = modal.getAttribute('data-has-types') === 'true';

        hienLoiModal('');
        inpTang.classList.remove('is-invalid');
        selLoai.classList.remove('is-invalid');

        document.getElementById('modalFloorTitle').textContent = floorName ? ('Thêm phòng \u2022 ' + floorName) : 'Thêm phòng mới';
        document.getElementById('modalFloorSub').textContent = floorName
            ? ('Thêm trực tiếp vào ' + floorName + ', không cần chuyển trang.')
            : 'Điền thông tin để thêm trực tiếp vào sơ đồ.';
        hiddenTenTang.value = floorName || '';

        inpSoPhong.value = suggest || '';
        inpTang.value = (floorNum !== null) ? String(floorNum) : '';
        hintTang.className = 'field-hint';
        hintTang.textContent = (floorNum !== null)
            ? ('Đã điền theo ' + floorName + ' (có thể sửa)')
            : 'Để trống nếu là phòng họp / khu riêng';

        var goiY = timLoaiPhongGoiY(row);
        if (goiY) {
            selLoai.value = goiY.value;
            hintLoai.className = 'field-hint is-ok';
            hintLoai.textContent = 'Gợi ý theo ' + floorName + ': ' + goiY.label;
        } else {
            selLoai.value = '';
            hintLoai.className = 'field-hint';
            hintLoai.textContent = 'Chọn loại phòng và đơn giá áp dụng';
        }

        btnLuu.disabled = !hasTypes;
        btnLuu.textContent = 'Lưu phòng';
        btnHuy.disabled = false;

        var hopLeSo = kiemTraTrungSoPhong();

        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        capNhatTrangThaiKhoaCuon();

        setTimeout(function () {
            if (!inpSoPhong.value || !hopLeSo) {
                inpSoPhong.focus();
                inpSoPhong.select();
            } else if (!selLoai.value && hasTypes) {
                selLoai.focus();
            } else if (hasTypes) {
                btnLuu.focus();
            } else {
                btnHuy.focus();
            }
        }, 60);
    }

    function moModalKhoiPhuc(modal) {
        dangGuiAdd = false;
        var tenTang = modal.getAttribute('data-init-ten-tang') || '';
        var soPhong = modal.getAttribute('data-init-so-phong') || '';
        var tang = modal.getAttribute('data-init-tang') || '';
        var loaiId = modal.getAttribute('data-init-loai-id') || '';
        var loi = modal.getAttribute('data-init-loi') || '';
        var hasTypes = modal.getAttribute('data-has-types') === 'true';

        var inpSoPhong = document.getElementById('addSoPhong');
        var inpTang = document.getElementById('addTang');
        var selLoai = document.getElementById('addLoaiPhong');
        var hiddenTenTang = document.getElementById('modalTenTangHidden');
        var btnLuu = document.getElementById('btnLuuThemPhong');
        var btnHuy = document.getElementById('btnHuyThemPhong');

        document.getElementById('modalFloorTitle').textContent = tenTang ? ('Thêm phòng \u2022 ' + tenTang) : 'Thêm phòng mới';
        document.getElementById('modalFloorSub').textContent = 'Kiểm tra lại thông tin phòng trước khi lưu.';
        hiddenTenTang.value = tenTang;

        inpSoPhong.value = soPhong;
        inpTang.value = tang;
        if (loaiId && loaiId !== '0') selLoai.value = loaiId;
        btnLuu.disabled = !hasTypes;
        btnLuu.textContent = 'Lưu phòng';
        btnHuy.disabled = false;

        hienLoiModal(loi);
        kiemTraTrungSoPhong();

        modal.classList.add('is-open');
        modal.setAttribute('aria-hidden', 'false');
        capNhatTrangThaiKhoaCuon();
        setTimeout(function () {
            var lowLoi = loi.toLowerCase();
            if (lowLoi.indexOf('loại phòng') !== -1 && hasTypes) {
                selLoai.classList.add('is-invalid');
                selLoai.focus();
            } else if (lowLoi.indexOf('tầng') !== -1) {
                inpTang.classList.add('is-invalid');
                inpTang.focus();
            } else {
                inpSoPhong.classList.add('is-invalid');
                inpSoPhong.focus();
                inpSoPhong.select();
            }
        }, 60);
    }

    function dongModal() {
        if (dangGuiAdd) return;
        var modal = document.getElementById('addSlotModal');
        if (!modal) return;
        modal.classList.remove('is-open');
        modal.setAttribute('aria-hidden', 'true');
        capNhatTrangThaiKhoaCuon();
        var nutCu = nutMoModalAdd;
        nutMoModalAdd = null;
        if (nutCu) nutCu.focus();
    }

    (function bindEvents() {
        var okBanner = document.getElementById('hopCanhBaoOk');
        if (okBanner) {
            setTimeout(function () { dongCanhBao('hopCanhBaoOk'); }, 5000);
        }

        var equipModal = document.getElementById('roomEquipModal');
        if (equipModal) {
            equipModal.addEventListener('click', function (e) {
                if (e.target === equipModal) dongModalThietBi();
            });
        }

        var modal = document.getElementById('addSlotModal');
        var form = document.getElementById('formThemPhongNhanh');
        var inpSoPhong = document.getElementById('addSoPhong');
        var inpTang = document.getElementById('addTang');
        var selLoai = document.getElementById('addLoaiPhong');
        var btnLuu = document.getElementById('btnLuuThemPhong');
        var btnHuy = document.getElementById('btnHuyThemPhong');

        if (modal) {
            modal.addEventListener('click', function (e) {
                if (e.target === modal) dongModal();
            });
        }
        document.addEventListener('keydown', function (e) {
            if (e.key !== 'Escape') return;
            if (equipModal && equipModal.classList.contains('is-open')) {
                dongModalThietBi();
                return;
            }
            if (modal && modal.classList.contains('is-open')) {
                dongModal();
            }
        });
        window.addEventListener('pageshow', function () {
            if (equipModal && equipModal.classList.contains('is-open')) {
                dongModalThietBi();
            }
        });

        if (inpSoPhong) {
            inpSoPhong.addEventListener('input', function () {
                hienLoiModal('');
                kiemTraTrungSoPhong();
            });
        }
        if (inpTang) {
            inpTang.addEventListener('input', function () {
                inpTang.classList.remove('is-invalid');
                hienLoiModal('');
            });
        }
        if (selLoai) {
            selLoai.addEventListener('change', function () {
                selLoai.classList.remove('is-invalid');
                hienLoiModal('');
            });
        }
        if (form) {
            form.addEventListener('submit', function (e) {
                if (dangGuiAdd) {
                    e.preventDefault();
                    return;
                }
                var soPhong = (inpSoPhong.value || '').trim();
                inpSoPhong.value = soPhong;
                var tangStr = (inpTang.value || '').trim();
                inpTang.value = tangStr;
                var loaiId = (selLoai.value || '').trim();

                if (!soPhong) {
                    e.preventDefault();
                    inpSoPhong.classList.add('is-invalid');
                    hienLoiModal('Vui lòng nhập số phòng.');
                    inpSoPhong.focus();
                    return;
                }
                if (globalUsedMap[soPhong.toUpperCase()]) {
                    e.preventDefault();
                    kiemTraTrungSoPhong();
                    hienLoiModal('Số phòng ' + soPhong + ' đã tồn tại trên sơ đồ. Vui lòng chọn số khác.');
                    inpSoPhong.focus();
                    inpSoPhong.select();
                    return;
                }
                if (tangStr && !/^\d+$/.test(tangStr)) {
                    e.preventDefault();
                    inpTang.classList.add('is-invalid');
                    hienLoiModal('Tầng phải là số nguyên không âm (hoặc để trống cho phòng họp).');
                    inpTang.focus();
                    return;
                }
                if (!loaiId) {
                    e.preventDefault();
                    selLoai.classList.add('is-invalid');
                    hienLoiModal('Vui lòng chọn loại phòng.');
                    selLoai.focus();
                    return;
                }

                dangGuiAdd = true;
                btnLuu.disabled = true;
                btnHuy.disabled = true;
                btnLuu.textContent = 'Đang lưu...';
            });
        }
    })();

    (function init() {
        sapXepTangCaoLenTren();
        ganIconGiuong();
        veMatCat();
        ganSuKienXemThietBi();

        var body = document.getElementById('buildingBody');
        var highlightNum = body ? (body.getAttribute('data-highlight-room') || '').trim() : '';
        if (highlightNum) {
            var cards = document.querySelectorAll('.room-card');
            for (var i = 0; i < cards.length; i++) {
                if ((cards[i].getAttribute('data-room-num') || '').trim() === highlightNum) {
                    cards[i].classList.add('is-just-added');
                    if (cards[i].scrollIntoView) {
                        cards[i].scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                    break;
                }
            }
        }

        var modal = document.getElementById('addSlotModal');
        if (modal && modal.getAttribute('data-auto-open') === 'true') {
            moModalKhoiPhuc(modal);
        }
    })();
</script>
</body>
</html>
