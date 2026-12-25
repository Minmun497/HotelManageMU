<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Manrope:wght@500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --font-1: "Inter", -apple-system, BlinkMacSystemFont, sans-serif;
            --font-2: "Manrope", "Inter", sans-serif;
            --espresso-950: #1A130E;
            --espresso-800: #332419;
            --espresso-600: #5A3E28;
            --sand-600: #8E6540;
            --sand-500: #B68D65;
            --sand-400: #C9A58E;
            --sand-soft: #EFE6DA;
            --text-dark: #231912;
            --text-muted: #786A5F;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            font-family: var(--font-1);
            background: #1A130E;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 28px 18px;
            -webkit-font-smoothing: antialiased;
        }

        /* ============================================================
         * NỀN ẢNH KHÁCH SẠN MỜ + CHUYỂN ẢNH TỰ ĐỘNG
         * ============================================================ */
        .bg-slideshow {
            position: fixed;
            inset: 0;
            z-index: 0;
            overflow: hidden;
            /* Nền dự phòng nếu ảnh chưa tải kịp */
            background:
                radial-gradient(circle at 18% 20%, rgba(182, 141, 101, 0.22), transparent 42%),
                radial-gradient(circle at 85% 82%, rgba(90, 62, 40, 0.28), transparent 48%),
                linear-gradient(135deg, #1E1712 0%, #2C221A 52%, #19130F 100%);
        }

        .bg-slide {
            position: absolute;
            inset: 0;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            filter: blur(5px);           /* Độ mờ của ảnh nền */
            transform: scale(1.06);      /* Tránh hở viền trắng khi blur */
            opacity: 0;
            transition: opacity 1.6s ease-in-out, transform 7s ease-out;
            will-change: opacity, transform;
        }

        .bg-slide.active {
            opacity: 1;
            transform: scale(1.12);      /* Hiệu ứng phóng nhẹ chậm */
        }

        .bg-overlay {
            position: absolute;
            inset: 0;
            /* Lớp phủ nâu trầm bán trong suốt giữ tông màu */
            background:
                radial-gradient(circle at 20% 20%, rgba(182, 141, 101, 0.16), transparent 48%),
                linear-gradient(135deg, rgba(26, 19, 14, 0.68) 0%, rgba(44, 34, 26, 0.56) 52%, rgba(22, 16, 12, 0.72) 100%);
        }

        .bg-dots {
            position: fixed;
            bottom: 22px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 3;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .bg-dot {
            width: 9px;
            height: 9px;
            border-radius: 999px;
            border: 1px solid rgba(250, 246, 241, 0.55);
            background: rgba(250, 246, 241, 0.22);
            cursor: pointer;
            padding: 0;
            transition: all 0.3s ease;
        }

        .bg-dot.active {
            width: 26px;
            background: var(--sand-400);
            border-color: var(--sand-400);
        }

        /* ============================================================
         * THẺ ĐĂNG NHẬP CHÍNH
         * ============================================================ */
        .auth-card {
            position: relative;
            z-index: 2;
            width: 100%;
            max-width: 960px;
            min-height: 580px;
            background: #FFFFFF;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 32px 75px rgba(0, 0, 0, 0.52), 0 0 0 1px rgba(201, 165, 142, 0.16);
            display: flex;
        }

        .auth-curves {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 1;
        }

        .auth-grid {
            position: relative;
            z-index: 2;
            width: 100%;
            display: grid;
            grid-template-columns: 44% 56%;
            min-height: 580px;
        }

        .auth-left {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 48px 42px 38px;
            color: #FAF6F1;
        }

        .auth-logo-circle {
            width: 76px;
            height: 76px;
            border-radius: 50%;
            background: #FFFFFF;
            color: var(--espresso-800);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 14px;
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.28);
        }

        .auth-brand-name {
            font-family: var(--font-2);
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.16em;
            text-transform: uppercase;
            color: var(--sand-400);
            margin-bottom: 34px;
        }

        .auth-left h1 {
            font-family: var(--font-2);
            font-size: 36px;
            font-weight: 800;
            letter-spacing: -0.025em;
            color: #FFFFFF;
            margin-bottom: 14px;
            line-height: 1.15;
        }

        .auth-left p {
            font-size: 14px;
            line-height: 1.65;
            color: rgba(250, 246, 241, 0.84);
            max-width: 265px;
            margin-bottom: 0;
        }

        .auth-left-foot {
            margin-top: 44px;
            font-size: 10.5px;
            letter-spacing: 0.2em;
            text-transform: uppercase;
            color: rgba(201, 165, 142, 0.75);
        }

        .auth-right {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 52px 58px;
        }

        .auth-form-wrap {
            width: 100%;
            max-width: 345px;
            text-align: center;
        }

        .auth-right h2 {
            font-family: var(--font-2);
            font-size: 40px;
            font-weight: 800;
            letter-spacing: -0.03em;
            color: var(--espresso-800);
            margin-bottom: 6px;
            line-height: 1.1;
        }

        .auth-subtitle {
            font-size: 13.5px;
            color: var(--text-muted);
            margin-bottom: 30px;
        }

        .auth-alert {
            background: #FCEAEA;
            color: #A61B1B;
            border: 1px solid #F5B5B5;
            border-radius: 12px;
            padding: 11px 16px;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 20px;
            text-align: left;
        }

        .auth-alert.success {
            background: #E6F6EC;
            color: #166534;
            border-color: #86EFAC;
        }

        .pill-field {
            position: relative;
            margin-bottom: 16px;
        }

        .pill-field .field-icon {
            position: absolute;
            left: 19px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--sand-600);
            pointer-events: none;
            display: flex;
        }

        .pill-field input {
            width: 100%;
            height: 50px;
            padding: 0 46px 0 48px;
            border-radius: 999px;
            border: 1.5px solid transparent;
            background: var(--sand-soft);
            font-family: var(--font-1);
            font-size: 14.5px;
            color: var(--text-dark);
            outline: none;
            transition: all 0.25s ease;
        }

        .pill-field input::placeholder { color: #8C7B6E; }

        .pill-field input:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 4px rgba(182, 141, 101, 0.2);
        }

        .toggle-pw {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: transparent;
            color: #8C7B6E;
            cursor: pointer;
            padding: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }

        .toggle-pw:hover { color: var(--espresso-800); }

        .auth-forgot {
            margin: 6px 0 26px;
            font-size: 12.5px;
        }

        .auth-forgot a {
            color: var(--text-muted);
            text-decoration: none;
            font-style: italic;
            transition: color 0.2s;
        }

        .auth-forgot a:hover { color: var(--sand-600); text-decoration: underline; }

        .btn-submit-pill {
            width: 210px;
            max-width: 100%;
            height: 48px;
            border: none;
            border-radius: 999px;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-2);
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.16em;
            text-transform: uppercase;
            cursor: pointer;
            box-shadow: 0 10px 24px rgba(142, 101, 64, 0.34);
            transition: all 0.25s ease;
        }

        .btn-submit-pill:hover {
            background: linear-gradient(135deg, var(--espresso-800) 0%, var(--espresso-950) 100%);
            box-shadow: 0 12px 26px rgba(26, 19, 14, 0.36);
            transform: translateY(-1px);
        }

        #forgotNotice {
            display: none;
            margin-top: 12px;
            font-size: 12.5px;
            color: var(--espresso-600);
            background: #FAF6F0;
            border: 1px dashed var(--sand-400);
            border-radius: 10px;
            padding: 9px 12px;
        }

        /* ============================================================
         * MOBILE
         * ============================================================ */
        @media (max-width: 780px) {
            body { padding: 14px; }
            .bg-dots { display: none; }
            .auth-card { max-width: 420px; min-height: auto; border-radius: 26px; }
            .auth-curves { display: none; }
            .auth-grid { grid-template-columns: 1fr; min-height: auto; }
            .auth-left {
                background: linear-gradient(160deg, var(--espresso-950) 0%, var(--espresso-800) 60%, var(--espresso-600) 100%);
                padding: 40px 28px 46px;
                border-radius: 0 0 54% 54% / 0 0 42px 42px;
            }
            .auth-brand-name { margin-bottom: 18px; }
            .auth-left h1 { font-size: 28px; margin-bottom: 8px; }
            .auth-left p { margin-bottom: 0; font-size: 13px; }
            .auth-left-foot { display: none; }
            .auth-right { padding: 34px 28px 38px; position: relative; }
            .auth-right::after {
                content: "";
                position: absolute;
                left: -26px;
                bottom: -26px;
                width: 84px;
                height: 84px;
                border-radius: 50%;
                background: linear-gradient(135deg, var(--espresso-800), var(--sand-500));
                pointer-events: none;
            }
            .auth-right h2 { font-size: 32px; }
            .auth-form-wrap { position: relative; z-index: 2; }
        }
        /* ===== MÀN HÌNH LOADING CHUYỂN TRANG ===== */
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
    opacity: 0;
    transition: opacity 0.2s ease;
}
#ynwa-loader.is-active {
    display: flex;
    opacity: 1;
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
    font-family: var(--font-2, "Manrope", sans-serif);
    font-size: 16px;
    font-weight: 800;
    letter-spacing: 0.28em;
    color: #C9A58E;
    text-transform: uppercase;
    margin-bottom: 6px;
}
.ynwa-loader-sub {
    font-family: var(--font-1, "Inter", sans-serif);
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
    font-family: var(--font-1, "Inter", sans-serif);
    font-size: 13px;
    color: rgba(250, 246, 241, 0.8);
    letter-spacing: 0.02em;
}
@keyframes ynwaSpin {
    to { transform: rotate(360deg); }
}
@keyframes ynwaPulse {
    0%, 100% { transform: scale(1); }
    50% { transform: scale(0.95); }
}

    </style>
</head>
<body>

<!-- LỚP ẢNH NỀN KHÁCH SẠN MỜ (thêm/bớt thẻ .bg-slide tùy ý) -->
<div class="bg-slideshow" id="bgSlideshow" aria-hidden="true">
    <div class="bg-slide active" style="background-image: url('<%= ctx %>/static/images/hotel-1.jpg');"></div>
    <div class="bg-slide" style="background-image: url('<%= ctx %>/static/images/hotel-2.jpg');"></div>
    <div class="bg-slide" style="background-image: url('<%= ctx %>/static/images/hotel-3.jpg');"></div>
    <div class="bg-overlay"></div>
</div>

<!-- THẺ ĐĂNG NHẬP -->
<div class="auth-card">
    <svg class="auth-curves" viewBox="0 0 960 580" preserveAspectRatio="none" aria-hidden="true">
        <defs>
            <linearGradient id="espressoGrad" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#1A130E"/>
                <stop offset="52%" stop-color="#332419"/>
                <stop offset="100%" stop-color="#6B4B30"/>
            </linearGradient>
            <linearGradient id="sandArcGrad" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#C9A58E"/>
                <stop offset="100%" stop-color="#2E2219"/>
            </linearGradient>
        </defs>
        <path d="M 0,0 L 325,0 C 460,115 470,395 415,580 L 0,580 Z" fill="url(#espressoGrad)"/>
        <circle cx="135" cy="120" r="195" fill="rgba(201,165,142,0.06)"/>
        <path d="M 0,492 Q 60,552 145,580 L 0,580 Z" fill="#FFFFFF"/>
        <path d="M 865,0 L 960,0 L 960,210 C 925,135 900,58 865,0 Z" fill="url(#sandArcGrad)"/>
    </svg>

    <div class="auth-grid">
        <div class="auth-left">
            <div class="auth-logo-circle">
                <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M3 21h18"/>
                    <path d="M5 21V7l7-4 7 4v14"/>
                    <path d="M9 9h1M14 9h1M9 13h1M14 13h1"/>
                    <path d="M10 21v-4h4v4"/>
                </svg>
            </div>
            <div class="auth-brand-name">HUCE</div>
            <h1>Welcome Back!</h1>
            <p>Đăng nhập để kết nối hệ thống quản lý phòng, đặt chỗ và dịch vụ của khách sạn.</p>
            <div class="auth-left-foot">You'll Never Walk Alone &bull; Hotel</div>
        </div>

        <div class="auth-right">
            <div class="auth-form-wrap">
                <h2>Đăng nhập</h2>
                <div class="auth-subtitle">Nhập tài khoản của bạn để tiếp tục</div>

                <c:set var="msgLoi" value="${not empty error ? error : loi}" />
                <c:if test="${not empty msgLoi}">
                    <div class="auth-alert"><c:out value="${msgLoi}"/></div>
                </c:if>
                <c:if test="${not empty success or not empty thanhCong}">
                    <div class="auth-alert success">
                        <c:out value="${not empty success ? success : thanhCong}"/>
                    </div>
                </c:if>

                <form action="<%= ctx %>/login" method="post">
                    <div class="pill-field">
                        <span class="field-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                <circle cx="12" cy="7" r="4"/>
                            </svg>
                        </span>
                        <input type="text" name="tenDangNhap" placeholder="Tên đăng nhập"
                               value="<c:out value='${param.tenDangNhap}'/>" required autofocus autocomplete="username">
                    </div>

                    <div class="pill-field">
                        <span class="field-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                                <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                            </svg>
                        </span>
                        <input type="password" id="matKhauInput" name="matKhau" placeholder="Mật khẩu"
                               required autocomplete="current-password">
                        <button type="button" class="toggle-pw" onclick="togglePassword()" aria-label="Hiện hoặc ẩn mật khẩu">
                            <svg id="eyeIcon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>

                    <div class="auth-forgot">
                        <a href="javascript:void(0)" onclick="toggleForgot()">Quên mật khẩu?</a>
                    </div>

                    <button type="submit" class="btn-submit-pill">Đăng nhập</button>

                    <div id="forgotNotice">Vui lòng liên hệ tài khoản Quản lý để được đặt lại mật khẩu.</div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- CHẤM CHỌN ẢNH NỀN (JS tự tạo theo số lượng .bg-slide) -->
<div class="bg-dots" id="bgDots" aria-label="Chuyển ảnh nền"></div>
<!-- Màn hình loading chuyển tiếp -->
<div id="ynwa-loader" aria-live="polite" aria-hidden="true">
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
    <div class="ynwa-loader-track"><div class="ynwa-loader-bar"></div></div>
    <div class="ynwa-loader-text">Đang xác thực tài khoản...</div>
</div>

<script>
    function togglePassword() {
        var inp = document.getElementById('matKhauInput');
        var icon = document.getElementById('eyeIcon');
        if (inp.type === 'password') {
            inp.type = 'text';
            icon.innerHTML = '<path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94"/>'
                + '<path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19"/>'
                + '<line x1="1" y1="1" x2="23" y2="23"/>';
        } else {
            inp.type = 'password';
            icon.innerHTML = '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>'
                + '<circle cx="12" cy="12" r="3"/>';
        }
    }

    function toggleForgot() {
        var el = document.getElementById('forgotNotice');
        el.style.display = (el.style.display === 'block') ? 'none' : 'block';
    }

    (function () {
        var slides = document.querySelectorAll('#bgSlideshow .bg-slide');
        var dotsWrap = document.getElementById('bgDots');
        if (slides.length <= 1) return;

        var current = 0;
        var intervalMs = 5500; // Thời gian đổi ảnh (5.5 giây)
        var timer = null;
        var dots = [];

        function showSlide(index) {
            slides[current].classList.remove('active');
            dots[current].classList.remove('active');
            current = (index + slides.length) % slides.length;
            slides[current].classList.add('active');
            dots[current].classList.add('active');
        }

        function startTimer() {
            clearInterval(timer);
            timer = setInterval(function () {
                showSlide(current + 1);
            }, intervalMs);
        }

        for (var i = 0; i < slides.length; i++) {
            (function (idx) {
                var btn = document.createElement('button');
                btn.type = 'button';
                btn.className = 'bg-dot' + (idx === 0 ? ' active' : '');
                btn.setAttribute('aria-label', 'Ảnh nền ' + (idx + 1));
                btn.addEventListener('click', function () {
                    showSlide(idx);
                    startTimer();
                });
                dotsWrap.appendChild(btn);
                dots.push(btn);
            })(i);
        }

        startTimer();
    })();
    (function () {
    var loader = document.getElementById('ynwa-loader');
    var form = document.querySelector('form[action$="/login"]');
    var KEY = 'ynwa_just_logged_in';

    function resetLoader() {
        try { sessionStorage.removeItem(KEY); } catch (e) {}
        if (loader) {
            loader.classList.remove('is-active');
            loader.setAttribute('aria-hidden', 'true');
        }
    }

    // Xóa cờ mỗi khi mở trang login hoặc bấm nút Back trình duyệt (kể cả khi sai mật khẩu)
    resetLoader();
    window.addEventListener('pageshow', resetLoader);

    if (form && loader) {
        form.addEventListener('submit', function () {
            try { sessionStorage.setItem(KEY, '1'); } catch (e) {}
            loader.classList.add('is-active');
            loader.setAttribute('aria-hidden', 'false');
        });
    }
})();

</script>
</body>
</html>
