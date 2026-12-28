<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.dao.BookingDAO"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%
    String sbCtx = request.getContextPath();

    String sbActive = request.getParameter("active");
    if (sbActive == null || sbActive.isEmpty()) {
        String sbPath = (String) request.getAttribute("jakarta.servlet.forward.servlet_path");
        if (sbPath == null) sbPath = request.getServletPath();
        if (sbPath == null) sbPath = "";

        if (sbPath.endsWith("/sodophong")) sbActive = "sodophong";
        else if (sbPath.endsWith("/baocao")) sbActive = "baocao";
        else if (sbPath.endsWith("/thietbi")) sbActive = "thietbi";
        else if (sbPath.endsWith("/kiemke")) sbActive = "kiemke";
        else if (sbPath.endsWith("/phong") || sbPath.endsWith("/loaiphong")
                || sbPath.endsWith("/phongthietbi")
                || sbPath.endsWith("/donxong")) sbActive = "phong";
        else if (sbPath.endsWith("/phongtrong")) sbActive = "phongtrong";
        else if (sbPath.endsWith("/hoso")) sbActive = "hoso";
        else if (sbPath.endsWith("/datphong") || sbPath.endsWith("/phonghop")) sbActive = "datphong";
        else if (sbPath.endsWith("/checkin")) sbActive = "checkin";
        else if (sbPath.endsWith("/khachhang") || sbPath.endsWith("/timkhach")) sbActive = "khachhang";
        else if (sbPath.endsWith("/dichvu") || sbPath.endsWith("/dichvubanchay")) sbActive = "dichvu";
        else if (sbPath.endsWith("/hoadon") || sbPath.endsWith("/dshoadon")
                || sbPath.endsWith("/inhoadon")) sbActive = "hoadon";
        else if (sbPath.endsWith("/nhanvien")) sbActive = "nhanvien";
        else sbActive = "tongquan";
    }
    pageContext.setAttribute("sbActive", sbActive);

    User sbCurrentUser = (User) session.getAttribute("user");
    int sbChoXacNhan = 0;
    if (sbCurrentUser != null
            && ("QUAN_LY".equals(sbCurrentUser.getVaiTro()) || "LE_TAN".equals(sbCurrentUser.getVaiTro()))) {
        try {
            sbChoXacNhan = new BookingDAO().demTatCaDonChoXacNhan();
        } catch (Exception ignored) {
            sbChoXacNhan = 0;
        }
    }
    pageContext.setAttribute("sbChoXacNhan", sbChoXacNhan);
%>
<c:set var="sbCtx" value="${pageContext.request.contextPath}"/>
<c:set var="sbVaiTro" value="${sessionScope.user != null ? sessionScope.user.vaiTro : ''}"/>
<!-- Ép toàn bộ trang (kể cả trang cũ chưa gắn ?v=...) nạp lại CSS mới -->
<link rel="stylesheet" href="<%= sbCtx %>/static/css/style.css?v=3">
<style>
    .app { display: block; min-height: 100vh; }
    .app > .sidebar {
        position: fixed;
        top: 0;
        left: 0;
        width: 260px;
        height: 100vh;
        overflow-y: auto;
        z-index: 100;
        display: flex;
        flex-direction: column;
        padding: 24px 16px 28px;
        background: linear-gradient(180deg, #16100C 0%, #1F1712 60%, #261C15 100%);
        border-right: 1px solid rgba(201, 165, 142, 0.14);
        box-sizing: border-box;
    }
    .app > .sidebar .brand {
        text-align: center;
        padding: 4px 10px 22px;
        margin-bottom: 16px;
        border-bottom: 1px solid rgba(201, 165, 142, 0.16);
    }
    .app > .sidebar .brand-mark {
        width: 44px;
        height: 44px;
        margin: 0 auto 12px;
        border-radius: 50%;
        background: rgba(201, 165, 142, 0.14);
        border: 1px solid rgba(201, 165, 142, 0.4);
        display: flex;
        align-items: center;
        justify-content: center;
        color: #C9A58E;
    }
    .app > .sidebar .brand h1 {
        font-family: "Manrope", "Inter", sans-serif;
        font-size: 13px;
        font-weight: 700;
        letter-spacing: 0.14em;
        line-height: 1.45;
        color: #FAF6F1;
        text-transform: uppercase;
        margin: 0;
    }
    .app > .sidebar .brand span {
        display: inline-block;
        margin-top: 4px;
        font-family: "Inter", sans-serif;
        font-size: 10px;
        font-weight: 600;
        letter-spacing: 0.36em;
        color: #C9A58E;
        text-transform: uppercase;
    }
    .app > .sidebar .nav-label {
        font-family: "Inter", sans-serif;
        font-size: 10px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.18em;
        color: rgba(201, 165, 142, 0.62);
        padding: 10px 14px 6px;
    }
    .app > .sidebar a {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 11px 14px;
        margin-bottom: 4px;
        border-radius: 8px;
        color: #DED2C5;
        text-decoration: none;
        font-family: "Inter", sans-serif;
        font-size: 14px;
        font-weight: 500;
        border-left: 3px solid transparent;
        line-height: 1.3;
        transition: all 0.2s ease;
    }
    .app > .sidebar a svg {
        width: 18px !important;
        height: 18px !important;
        min-width: 18px;
        flex-shrink: 0;
        opacity: 0.82;
    }
    .app > .sidebar a:hover {
        background: rgba(201, 165, 142, 0.12);
        color: #FFFFFF;
    }
    .app > .sidebar a:hover svg { opacity: 1; color: #C9A58E; }
    .app > .sidebar a.active {
        background: linear-gradient(90deg, rgba(182, 141, 101, 0.26) 0%, rgba(182, 141, 101, 0.06) 100%);
        border-left-color: #B68D65;
        color: #FFFFFF;
        font-weight: 600;
    }
    .app > .sidebar a.active svg { opacity: 1; color: #C9A58E; }
    .app > .sidebar a .nav-badge-pending {
        margin-left: auto;
        min-width: 20px;
        height: 20px;
        padding: 0 6px;
        border-radius: 999px;
        background: #DC2626;
        color: #FFFFFF;
        font-family: "Inter", sans-serif;
        font-size: 11px;
        font-weight: 700;
        line-height: 20px;
        text-align: center;
        box-shadow: 0 0 0 2px rgba(220, 38, 38, 0.28);
        flex-shrink: 0;
        font-variant-numeric: tabular-nums;
    }
    .app > .sidebar .sidebar-footer {
        margin-top: auto;
        padding-top: 18px;
        border-top: 1px solid rgba(201, 165, 142, 0.12);
        font-family: "Inter", sans-serif;
        font-size: 11px;
        color: rgba(222, 210, 197, 0.45);
        text-align: center;
        letter-spacing: 0.08em;
    }
    .app > .main {
        margin-left: 260px;
        min-width: 0;
        min-height: 100vh;
    }
    .app > .main > .topbar {
        position: sticky;
        top: 0;
        z-index: 50;
    }
    @media (max-width: 720px) {
        .app > .sidebar { position: static; width: 100%; height: auto; }
        .app > .main { margin-left: 0; }
    }
</style>
<!-- ===== MÀN HÌNH LOADING SAU KHI ĐĂNG NHẬP (CHẠY 1 LẦN) ===== -->
<style>
    #ynwa-loader {
        position: fixed;
        inset: 0;
        z-index: 99999;
        display: none;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        background:
            radial-gradient(circle at 50% 42%, rgba(182, 141, 101, 0.16), transparent 46%),
            linear-gradient(145deg, #16100C 0%, #241A13 55%, #16100C 100%);
        color: #FAF6F1;
        opacity: 1;
        transition: opacity 0.55s ease, transform 0.55s ease;
    }
    #ynwa-loader.is-active { display: flex; }
    #ynwa-loader.is-hiding {
        opacity: 0;
        transform: scale(1.025);
        pointer-events: none;
    }
    .ynwa-loader-emblem {
        position: relative;
        width: 96px;
        height: 96px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin-bottom: 22px;
    }
    .ynwa-loader-ring {
        position: absolute;
        inset: 0;
        border-radius: 50%;
        border: 2.5px solid rgba(201, 165, 142, 0.18);
        border-top-color: #E2C3A3;
        border-right-color: #B68D65;
        animation: ynwaSpin 0.95s linear infinite;
    }
    .ynwa-loader-core {
        width: 68px;
        height: 68px;
        border-radius: 50%;
        background: #FFFFFF;
        color: #332419;
        display: flex;
        align-items: center;
        justify-content: center;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.35);
        animation: ynwaPulse 1.8s ease-in-out infinite;
    }
    .ynwa-loader-brand {
        font-family: "Manrope", "Inter", sans-serif;
        font-size: 16px;
        font-weight: 800;
        letter-spacing: 0.28em;
        color: #C9A58E;
        text-transform: uppercase;
        margin-bottom: 6px;
    }
    .ynwa-loader-sub {
        font-family: "Inter", sans-serif;
        font-size: 10.5px;
        letter-spacing: 0.22em;
        color: rgba(250, 246, 241, 0.5);
        text-transform: uppercase;
        margin-bottom: 26px;
    }
    .ynwa-loader-track {
        width: 220px;
        height: 3px;
        border-radius: 999px;
        background: rgba(201, 165, 142, 0.2);
        overflow: hidden;
        margin-bottom: 14px;
    }
    .ynwa-loader-bar {
        width: 35%;
        height: 100%;
        border-radius: 999px;
        background: linear-gradient(90deg, #B68D65 0%, #E8CBAE 100%);
        transition: width 1.1s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .ynwa-loader-text {
        font-family: "Inter", sans-serif;
        font-size: 13px;
        color: rgba(250, 246, 241, 0.82);
        letter-spacing: 0.02em;
    }
    @keyframes ynwaSpin { to { transform: rotate(360deg); } }
    @keyframes ynwaPulse {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(0.95); }
    }
</style>
<div id="ynwa-loader" aria-hidden="true">
    <div class="ynwa-loader-emblem">
        <div class="ynwa-loader-ring"></div>
        <div class="ynwa-loader-core">
            <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                <path d="M3 21h18"/>
                <path d="M5 21V7l7-4 7 4v14"/>
                <path d="M9 9h1M14 9h1M9 13h1M14 13h1"/>
                <path d="M10 21v-4h4v4"/>
            </svg>
        </div>
    </div>
    <div class="ynwa-loader-brand">HUCE</div>
    <div class="ynwa-loader-sub">You'll Never Walk Alone &bull; Hotel</div>
    <div class="ynwa-loader-track"><div class="ynwa-loader-bar" id="ynwaLoaderBar"></div></div>
    <div class="ynwa-loader-text" id="ynwaLoaderText"><c:choose><c:when test="${sbVaiTro == 'QUAN_LY'}">Đang mở bảng điều khiển Quản lý...</c:when><c:when test="${sbVaiTro == 'LE_TAN'}">Đang mở không gian làm việc Lễ tân...</c:when><c:when test="${sbVaiTro == 'KHACH_HANG'}">Đang mở trang Khách hàng...</c:when><c:otherwise>Đang mở hệ thống...</c:otherwise></c:choose></div>
</div>
<script>
    (function () {
        var KEY = 'ynwa_just_logged_in';
        var show = false;
        try {
            show = sessionStorage.getItem(KEY) === '1';
            if (show) sessionStorage.removeItem(KEY);
        } catch (e) {}

        var loader = document.getElementById('ynwa-loader');
        if (!show || !loader) return;

        // Hiện ngay lập tức để nối liền với màn hình login, không bị nháy trắng
        loader.classList.add('is-active');
        var bar = document.getElementById('ynwaLoaderBar');
        var txt = document.getElementById('ynwaLoaderText');

        setTimeout(function () {
            if (bar) bar.style.width = '100%';
        }, 40);

        setTimeout(function () {
            if (txt) txt.textContent = 'Chào mừng trở lại!';
        }, 1050);

        setTimeout(function () {
            loader.classList.add('is-hiding');
            setTimeout(function () {
                if (loader && loader.parentNode) loader.parentNode.removeChild(loader);
            }, 600);
        }, 1400);
    })();
</script>

<aside class="sidebar">
    <div class="brand">
        <div class="brand-mark">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                <path d="M3 21h18"/>
                <path d="M5 21V7l7-4 7 4v14"/>
                <path d="M9 9h1M14 9h1M9 13h1M14 13h1"/>
                <path d="M10 21v-4h4v4"/>
            </svg>
        </div>
        <h1>YOU'LL NEVER<br>WALK ALONE</h1>
        <span>HOTEL</span>
    </div>

    <c:choose>
        <c:when test="${sbVaiTro == 'QUAN_LY'}">
            <div class="nav-label">Tổng quan</div>
            <a href="${sbCtx}/quanly/home" class="${sbActive == 'tongquan' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>
                <span>Dashboard</span>
            </a>

            <a href="${sbCtx}/quanly/baocao" class="${sbActive == 'baocao' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M3 3v18h18"/><path d="M7 16v-4"/><path d="M12 16V8"/><path d="M17 16v-6"/>
                </svg>
                <span>Báo cáo</span>
            </a>

            <div class="nav-label">Vận hành</div>
            <a href="${sbCtx}/quanly/phong" class="${sbActive == 'phong' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M3 7v11"/><path d="M21 18v-7a2 2 0 0 0-2-2H8v9"/>
                    <path d="M3 14h18"/><circle cx="6.5" cy="10.5" r="1.5"/>
                </svg>
                <span>Phòng</span>
            </a>

            <a href="${sbCtx}/quanly/thietbi" class="${sbActive == 'thietbi' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/>
                    <polyline points="3.27 6.96 12 12.01 20.73 6.96"/>
                    <line x1="12" y1="22.08" x2="12" y2="12"/>
                </svg>
                <span>Thiết bị</span>
            </a>

            <a href="${sbCtx}/quanly/sodophong" class="${sbActive == 'sodophong' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="3" width="18" height="18" rx="2"/><path d="M3 9h18"/><path d="M9 21V9"/><path d="M15 21V9"/>
                </svg>
                <span>Sơ đồ phòng</span>
            </a>

            <a href="${sbCtx}/quanly/datphong" class="${sbActive == 'datphong' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/>
                    <path d="m9 16 2 2 4-4"/>
                </svg>
                <span>Đặt phòng</span>
                <c:if test="${sbChoXacNhan > 0}">
                    <span class="nav-badge-pending" title="${sbChoXacNhan} đơn chờ xác nhận">${sbChoXacNhan > 99 ? '99+' : sbChoXacNhan}</span>
                </c:if>
            </a>

            <a href="${sbCtx}/quanly/checkin" class="${sbActive == 'checkin' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
                    <polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/>
                </svg>
                <span>Check-in / Check-out</span>
            </a>

            <a href="${sbCtx}/quanly/kiemke" class="${sbActive == 'kiemke' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="8" y="2" width="8" height="4" rx="1" ry="1"/>
                    <path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/>
                    <path d="m9 14 2 2 4-4"/>
                </svg>
                <span>Kiểm kê</span>
            </a>

            <div class="nav-label">Khách &amp; Tài chính</div>
            <a href="${sbCtx}/quanly/khachhang" class="${sbActive == 'khachhang' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/>
                    <path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                </svg>
                <span>Khách hàng</span>
            </a>

            <a href="${sbCtx}/quanly/dichvu" class="${sbActive == 'dichvu' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M18 8h1a4 4 0 0 1 0 8h-1"/><path d="M2 8h16v9a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4V8z"/>
                    <line x1="6" y1="1" x2="6" y2="4"/><line x1="10" y1="1" x2="10" y2="4"/><line x1="14" y1="1" x2="14" y2="4"/>
                </svg>
                <span>Dịch vụ</span>
            </a>

            <a href="${sbCtx}/quanly/hoadon" class="${sbActive == 'hoadon' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <polyline points="14 2 14 8 20 8"/><line x1="8" y1="13" x2="16" y2="13"/><line x1="8" y1="17" x2="13" y2="17"/>
                </svg>
                <span>Hoá đơn</span>
            </a>

            <div class="nav-label">Hệ thống</div>
            <a href="${sbCtx}/quanly/nhanvien" class="${sbActive == 'nhanvien' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                    <circle cx="12" cy="10" r="2.5"/><path d="M8.5 16c.8-1.6 2.1-2.5 3.5-2.5s2.7.9 3.5 2.5"/>
                </svg>
                <span>Nhân viên</span>
            </a>
        </c:when>
        <c:when test="${sbVaiTro == 'LE_TAN'}">
            <div class="nav-label">Tổng quan</div>
            <a href="${sbCtx}/letan/home" class="${sbActive == 'tongquan' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>
                <span>Trang chủ</span>
            </a>

            <div class="nav-label">Vận hành</div>
            <a href="${sbCtx}/letan/phong" class="${sbActive == 'phong' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M3 7v11"/><path d="M21 18v-7a2 2 0 0 0-2-2H8v9"/>
                    <path d="M3 14h18"/><circle cx="6.5" cy="10.5" r="1.5"/>
                </svg>
                <span>Phòng</span>
            </a>

            <a href="${sbCtx}/letan/sodophong" class="${sbActive == 'sodophong' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="3" width="18" height="18" rx="2"/><path d="M3 9h18"/><path d="M9 21V9"/><path d="M15 21V9"/>
                </svg>
                <span>Sơ đồ phòng</span>
            </a>

            <a href="${sbCtx}/letan/datphong" class="${sbActive == 'datphong' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/>
                    <path d="m9 16 2 2 4-4"/>
                </svg>
                <span>Đặt phòng</span>
                <c:if test="${sbChoXacNhan > 0}">
                    <span class="nav-badge-pending" title="${sbChoXacNhan} đơn chờ xác nhận">${sbChoXacNhan > 99 ? '99+' : sbChoXacNhan}</span>
                </c:if>
            </a>

            <a href="${sbCtx}/letan/checkin" class="${sbActive == 'checkin' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
                    <polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/>
                </svg>
                <span>Check-in / Check-out</span>
            </a>

            <a href="${sbCtx}/letan/kiemke" class="${sbActive == 'kiemke' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="8" y="2" width="8" height="4" rx="1" ry="1"/>
                    <path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/>
                    <path d="m9 14 2 2 4-4"/>
                </svg>
                <span>Kiểm kê</span>
            </a>

            <div class="nav-label">Khách &amp; Tài chính</div>
            <a href="${sbCtx}/letan/khachhang" class="${sbActive == 'khachhang' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/>
                    <path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                </svg>
                <span>Khách hàng</span>
            </a>

            <a href="${sbCtx}/letan/dichvu" class="${sbActive == 'dichvu' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M18 8h1a4 4 0 0 1 0 8h-1"/><path d="M2 8h16v9a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4V8z"/>
                    <line x1="6" y1="1" x2="6" y2="4"/><line x1="10" y1="1" x2="10" y2="4"/><line x1="14" y1="1" x2="14" y2="4"/>
                </svg>
                <span>Dịch vụ</span>
            </a>

            <a href="${sbCtx}/letan/hoadon" class="${sbActive == 'hoadon' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <polyline points="14 2 14 8 20 8"/><line x1="8" y1="13" x2="16" y2="13"/><line x1="8" y1="17" x2="13" y2="17"/>
                </svg>
                <span>Hoá đơn</span>
            </a>
        </c:when>
        <c:when test="${sbVaiTro == 'KHACH_HANG'}">
            <div class="nav-label">Khách hàng</div>
            <a href="${sbCtx}/khach/home" class="${sbActive == 'tongquan' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/>
                    <rect x="14" y="14" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/>
                </svg>
                <span>Trang chủ</span>
            </a>

            <a href="${sbCtx}/khach/phongtrong" class="${sbActive == 'phongtrong' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
                </svg>
                <span>Tìm phòng trống</span>
            </a>

            <a href="${sbCtx}/khach/datphong" class="${sbActive == 'datphong' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/>
                    <path d="m9 16 2 2 4-4"/>
                </svg>
                <span>Đặt phòng của tôi</span>
            </a>

            <a href="${sbCtx}/khach/hoso" class="${sbActive == 'hoso' ? 'active' : ''}">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                </svg>
                <span>Hồ sơ</span>
            </a>
        </c:when>
        <c:otherwise>
            <a href="${sbCtx}/logout">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                    <polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/>
                </svg>
                <span>Đăng xuất</span>
            </a>
        </c:otherwise>
    </c:choose>

    <div class="sidebar-footer">YNWA HOTEL &bull; PMS</div>
</aside>
