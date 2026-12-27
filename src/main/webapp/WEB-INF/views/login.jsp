<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    String ctx = request.getContextPath();
    String initialMode = (String) request.getAttribute("initialMode");
    if (initialMode == null) {
        String fwdPath = (String) request.getAttribute("jakarta.servlet.forward.servlet_path");
        String servletPath = request.getServletPath();
        String uri = request.getRequestURI();
        if ((fwdPath != null && fwdPath.endsWith("/register"))
                || (servletPath != null && servletPath.endsWith("/register"))
                || (uri != null && uri.endsWith("/register"))) {
            initialMode = "register";
        } else {
            initialMode = "login";
        }
    }
    boolean isRegister = "register".equals(initialMode);
    pageContext.setAttribute("isRegister", isRegister);
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= isRegister ? "Đăng ký tài khoản" : "Đăng nhập" %> - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            --err-accent: #D46A54;
            --err-accent-deep: #C0553F;
            --ease-curtain: cubic-bezier(0.72, 0, 0.24, 1);
            --ease-soft: cubic-bezier(0.22, 1, 0.36, 1);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            font-family: var(--font-1);
            background: #1A130E;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px 18px;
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
            filter: blur(5px);
            transform: scale(1.06);
            opacity: 0;
            transition: opacity 1.6s ease-in-out, transform 7s ease-out;
            will-change: opacity, transform;
        }

        .bg-slide.active {
            opacity: 1;
            transform: scale(1.12);
        }

        .bg-overlay {
            position: absolute;
            inset: 0;
            background:
                radial-gradient(circle at 20% 20%, rgba(182, 141, 101, 0.16), transparent 48%),
                linear-gradient(135deg, rgba(26, 19, 14, 0.68) 0%, rgba(44, 34, 26, 0.56) 52%, rgba(22, 16, 12, 0.72) 100%);
        }

        .bg-dots {
            position: fixed;
            bottom: 20px;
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
         * THẺ CHÍNH (ĐĂNG NHẬP ↔ ĐĂNG KÝ TRƯỢT LIỀN MẠCH)
         * ============================================================ */
        .auth-card {
            position: relative;
            z-index: 2;
            width: 100%;
            max-width: 960px;
            height: 604px;
            background: #FFFFFF;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 32px 75px rgba(0, 0, 0, 0.52), 0 0 0 1px rgba(201, 165, 142, 0.16);
        }

        .auth-card.is-static,
        .auth-card.is-static *,
        .auth-card.is-static *::before,
        .auth-card.is-static *::after {
            transition: none !important;
        }

        .corner-arc {
            position: absolute;
            top: 0;
            width: 112px;
            height: 220px;
            pointer-events: none;
            z-index: 2;
            transition: opacity 0.55s ease, transform 0.8s var(--ease-curtain);
        }

        .corner-arc-tr {
            right: 0;
            opacity: 1;
            transform: translate3d(0, 0, 0);
        }

        .corner-arc-tl {
            left: 0;
            opacity: 0;
            transform: translate3d(-26px, -22px, 0);
        }

        .auth-card.is-register .corner-arc-tr {
            opacity: 0;
            transform: translate3d(26px, -22px, 0);
        }

        .auth-card.is-register .corner-arc-tl {
            opacity: 1;
            transform: translate3d(0, 0, 0);
        }

        /* ============================================================
         * TẦNG 2 FORM
         * ============================================================ */
        .auth-forms-stage {
            position: relative;
            width: 100%;
            height: 100%;
            z-index: 10;
        }

        .auth-form-panel {
            position: absolute;
            top: 0;
            height: 100%;
            width: 56%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            will-change: transform, opacity, filter;
        }

        .form-login {
            left: 44%;
            padding: 40px 54px;
            z-index: 12;
            opacity: 1;
            transform: translate3d(0, 0, 0);
            filter: blur(0);
            pointer-events: auto;
            transition:
                opacity 0.42s ease 0.2s,
                transform 0.62s var(--ease-soft) 0.16s,
                filter 0.45s ease 0.18s;
        }

        .auth-card.is-register .form-login {
            z-index: 8;
            opacity: 0;
            transform: translate3d(38px, 0, 0);
            filter: blur(4px);
            pointer-events: none;
            transition:
                opacity 0.28s ease 0s,
                transform 0.52s var(--ease-curtain) 0s,
                filter 0.3s ease 0s;
        }

        .form-register {
            left: 0;
            padding: 32px 44px;
            z-index: 8;
            opacity: 0;
            transform: translate3d(-38px, 0, 0);
            filter: blur(4px);
            pointer-events: none;
            transition:
                opacity 0.28s ease 0s,
                transform 0.52s var(--ease-curtain) 0s,
                filter 0.3s ease 0s;
        }

        .auth-card.is-register .form-register {
            z-index: 12;
            opacity: 1;
            transform: translate3d(0, 0, 0);
            filter: blur(0);
            pointer-events: auto;
            transition:
                opacity 0.42s ease 0.2s,
                transform 0.62s var(--ease-soft) 0.16s,
                filter 0.45s ease 0.18s;
        }

        .auth-form-wrap {
            width: 100%;
            max-width: 350px;
            text-align: center;
        }

        .auth-form-wrap.is-wide {
            max-width: 440px;
        }

        .auth-form-panel h2 {
            font-family: var(--font-2);
            font-size: 38px;
            font-weight: 800;
            letter-spacing: -0.03em;
            color: var(--espresso-800);
            margin-bottom: 5px;
            line-height: 1.12;
        }

        .form-register h2 {
            font-size: 35px;
        }

        .auth-subtitle {
            font-size: 13.5px;
            color: var(--text-muted);
            margin-bottom: 24px;
        }

        .form-register .auth-subtitle {
            margin-bottom: 18px;
        }

        /* ============================================================
         * THÔNG BÁO SERVER (LỖI / THÀNH CÔNG)
         * ============================================================ */
        .auth-alert {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            background: #FDF2F0;
            color: #9A2E22;
            border: 1px solid #ECC0B8;
            border-radius: 14px;
            padding: 10px 14px 10px 11px;
            font-size: 12.5px;
            font-weight: 500;
            margin-bottom: 16px;
            text-align: left;
            line-height: 1.45;
            box-shadow: 0 4px 14px rgba(154, 46, 34, 0.08);
            animation: alertSlideIn 0.28s var(--ease-soft);
        }

        .auth-alert-icon {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            flex-shrink: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-top: 1px;
            background: rgba(212, 106, 84, 0.16);
            color: #C0553F;
        }

        .auth-alert.success {
            background: #EDF8F1;
            color: #1B5E38;
            border-color: #B4E0C4;
            box-shadow: 0 4px 14px rgba(27, 94, 56, 0.08);
        }

        .auth-alert.success .auth-alert-icon {
            background: rgba(27, 94, 56, 0.14);
            color: #1B5E38;
        }

        @keyframes alertSlideIn {
            from { opacity: 0; transform: translate3d(0, -6px, 0); }
            to { opacity: 1; transform: translate3d(0, 0, 0); }
        }

        /* ============================================================
         * Ô NHẬP + TOOLTIP BÁO LỖI ESPRESSO & SAND
         * ============================================================ */
        .field-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .pill-field {
            position: relative;
            margin-bottom: 14px;
            min-width: 0;
        }

        .form-register .pill-field {
            margin-bottom: 12px;
        }

        .pill-field.has-error {
            z-index: 30;
        }

        .pill-field.is-shaking {
            animation: fieldShake 0.36s ease;
        }

        @keyframes fieldShake {
            0%, 100% { transform: translateX(0); }
            20% { transform: translateX(-5px); }
            40% { transform: translateX(5px); }
            60% { transform: translateX(-3px); }
            80% { transform: translateX(3px); }
        }

        .pill-field .field-icon {
            position: absolute;
            left: 17px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--sand-600);
            pointer-events: none;
            display: flex;
            transition: color 0.2s ease;
        }

        .form-register .pill-field .field-icon {
            left: 15px;
        }

        .pill-field input {
            width: 100%;
            height: 49px;
            padding: 0 46px 0 46px;
            border-radius: 999px;
            border: 1.5px solid transparent;
            background: var(--sand-soft);
            font-family: var(--font-1);
            font-size: 14px;
            color: var(--text-dark);
            outline: none;
            transition: all 0.25s ease;
        }

        .form-register .pill-field input {
            height: 45px;
            padding: 0 16px 0 40px;
            font-size: 13.5px;
        }

        .form-register .pill-field.has-toggle input {
            padding-right: 38px;
        }

        .pill-field input::placeholder { color: #8C7B6E; }

        .pill-field input:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 4px rgba(182, 141, 101, 0.2);
        }

        .pill-field.has-error input {
            background: #FFF6F4;
            border-color: var(--err-accent);
            box-shadow: 0 0 0 4px rgba(212, 106, 84, 0.14);
        }

        .pill-field.has-error input:focus {
            background: #FFFFFF;
            border-color: var(--err-accent-deep);
            box-shadow: 0 0 0 4px rgba(212, 106, 84, 0.22);
        }

        .pill-field.has-error .field-icon {
            color: var(--err-accent-deep);
        }

        .field-tip {
            position: absolute;
            left: 16px;
            bottom: calc(100% + 10px);
            z-index: 40;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            width: max-content;
            max-width: min(290px, calc(100vw - 64px));
            padding: 8px 13px 8px 9px;
            border-radius: 12px;
            background: linear-gradient(180deg, #2E2118 0%, #1E150F 100%);
            border: 1px solid rgba(224, 118, 92, 0.54);
            box-shadow:
                0 12px 26px rgba(26, 19, 14, 0.34),
                0 2px 6px rgba(26, 19, 14, 0.18),
                inset 0 1px 0 rgba(255, 255, 255, 0.07);
            color: #FAF6F1;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 500;
            line-height: 1.35;
            text-align: left;
            white-space: nowrap;
            cursor: pointer;
            animation: tipPop 0.24s var(--ease-soft) forwards;
        }

        .pill-field.tip-right .field-tip {
            left: auto;
            right: 14px;
        }

        .field-tip::after {
            content: "";
            position: absolute;
            left: 22px;
            bottom: -5px;
            width: 9px;
            height: 9px;
            background: #1E150F;
            border-right: 1px solid rgba(224, 118, 92, 0.54);
            border-bottom: 1px solid rgba(224, 118, 92, 0.54);
            transform: rotate(45deg);
            border-radius: 0 0 2px 0;
        }

        .pill-field.tip-right .field-tip::after {
            left: auto;
            right: 22px;
        }

        .field-tip-icon {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            flex-shrink: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: rgba(228, 125, 100, 0.2);
            color: #FFA088;
        }

        @keyframes tipPop {
            0% { opacity: 0; transform: translate3d(0, 6px, 0) scale(0.95); }
            100% { opacity: 1; transform: translate3d(0, 0, 0) scale(1); }
        }

        .toggle-pw {
            position: absolute;
            right: 12px;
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

        .form-register .toggle-pw { right: 8px; }
        .toggle-pw:hover { color: var(--espresso-800); }

        .auth-forgot {
            margin: 4px 0 22px;
            font-size: 12.5px;
        }

        .auth-forgot a {
            color: var(--text-muted);
            text-decoration: none;
            font-style: italic;
            transition: color 0.2s;
        }

        .auth-forgot a:hover { color: var(--sand-600); text-decoration: underline; }

        .auth-hint {
            font-size: 12px;
            color: var(--text-muted);
            margin: 2px 0 16px;
            line-height: 1.4;
        }

        .btn-submit-pill {
            width: 215px;
            max-width: 100%;
            height: 47px;
            border: none;
            border-radius: 999px;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-2);
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.15em;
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

        /* Nhắc quên mật khẩu */
        #forgotNotice {
            display: flex;
            align-items: center;
            gap: 9px;
            max-height: 0;
            opacity: 0;
            overflow: hidden;
            margin-top: 0;
            padding: 0 13px;
            font-size: 12.5px;
            line-height: 1.4;
            text-align: left;
            color: var(--espresso-600);
            background: #FAF5EE;
            border: 1px solid rgba(182, 141, 101, 0);
            border-radius: 12px;
            pointer-events: none;
            transition:
                max-height 0.32s var(--ease-soft),
                opacity 0.24s ease,
                margin-top 0.28s var(--ease-soft),
                padding 0.28s var(--ease-soft),
                border-color 0.24s ease;
        }

        #forgotNotice.is-open {
            max-height: 90px;
            opacity: 1;
            margin-top: 14px;
            padding: 10px 13px;
            border-color: rgba(182, 141, 101, 0.42);
            pointer-events: auto;
        }

        #forgotNotice .notice-icon {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            flex-shrink: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: rgba(182, 141, 101, 0.2);
            color: var(--sand-600);
        }

        .auth-switch {
            margin-top: 20px;
            padding-top: 16px;
            border-top: 1px solid rgba(182, 141, 101, 0.24);
            font-size: 13.5px;
            color: var(--text-muted);
        }

        .auth-switch a {
            color: var(--sand-600);
            font-weight: 700;
            text-decoration: none;
            margin-left: 4px;
            transition: color 0.2s ease;
        }

        .auth-switch a:hover {
            color: var(--espresso-800);
            text-decoration: underline;
        }

        /* ============================================================
         * RÈM ESPRESSO TRƯỢT (TRÁI ⇄ PHẢI)
         * ============================================================ */
        .auth-overlay-track {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            z-index: 20;
            pointer-events: none;
            transform: translate3d(0, 0, 0);
            transition: transform 0.8s var(--ease-curtain);
            will-change: transform;
        }

        .auth-card.is-register .auth-overlay-track {
            transform: translate3d(56%, 0, 0);
        }

        .auth-overlay-surface {
            position: relative;
            width: 44%;
            height: 100%;
            background: linear-gradient(150deg, #1A130E 0%, #332419 52%, #6B4B30 100%);
            border-radius: 0 92px 72px 0 / 0 46% 54% 0;
            box-shadow: 18px 0 48px rgba(26, 19, 14, 0.24);
            overflow: hidden;
            pointer-events: auto;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 40px 44px 36px 36px;
            text-align: center;
            color: #FAF6F1;
            transition:
                border-radius 0.8s var(--ease-curtain),
                box-shadow 0.8s var(--ease-curtain),
                padding 0.8s var(--ease-curtain);
        }

        .auth-card.is-register .auth-overlay-surface {
            border-radius: 92px 0 0 72px / 46% 0 0 54%;
            box-shadow: -18px 0 48px rgba(26, 19, 14, 0.24);
            padding: 40px 36px 36px 44px;
        }

        .auth-overlay-surface::before {
            content: "";
            position: absolute;
            top: -95px;
            left: -75px;
            width: 390px;
            height: 390px;
            border-radius: 50%;
            background: rgba(201, 165, 142, 0.08);
            pointer-events: none;
            transition: transform 0.8s var(--ease-curtain);
        }

        .auth-card.is-register .auth-overlay-surface::before {
            transform: translate3d(165px, 28px, 0);
        }

        .cutout-corner {
            position: absolute;
            bottom: -48px;
            width: 132px;
            height: 132px;
            border-radius: 50%;
            background: #FFFFFF;
            pointer-events: none;
            transition: opacity 0.55s ease, transform 0.75s var(--ease-curtain);
        }

        .cutout-bl {
            left: -48px;
            opacity: 1;
            transform: scale(1);
        }

        .cutout-br {
            right: -48px;
            opacity: 0;
            transform: scale(0.65);
        }

        .auth-card.is-register .cutout-bl {
            opacity: 0;
            transform: scale(0.65);
        }

        .auth-card.is-register .cutout-br {
            opacity: 1;
            transform: scale(1);
        }

        .auth-logo-circle {
            position: relative;
            z-index: 2;
            width: 74px;
            height: 74px;
            border-radius: 50%;
            background: #FFFFFF;
            color: var(--espresso-800);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 14px;
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.28);
            flex-shrink: 0;
        }

        .auth-brand-name {
            position: relative;
            z-index: 2;
            font-family: var(--font-2);
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.16em;
            text-transform: uppercase;
            color: var(--sand-400);
            margin-bottom: 26px;
        }

        .overlay-copy-stack {
            position: relative;
            z-index: 2;
            display: grid;
            width: 100%;
            max-width: 280px;
            align-items: center;
        }

        .overlay-copy {
            grid-area: 1 / 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            will-change: transform, opacity;
        }

        .overlay-copy h1 {
            font-family: var(--font-2);
            font-size: 34px;
            font-weight: 800;
            letter-spacing: -0.025em;
            color: #FFFFFF;
            margin-bottom: 12px;
            line-height: 1.15;
        }

        .overlay-copy p {
            font-size: 13.5px;
            line-height: 1.65;
            color: rgba(250, 246, 241, 0.84);
            margin-bottom: 24px;
        }

        .overlay-copy-login {
            opacity: 1;
            transform: translate3d(0, 0, 0);
            pointer-events: auto;
            transition:
                opacity 0.42s ease 0.22s,
                transform 0.58s var(--ease-soft) 0.18s;
        }

        .auth-card.is-register .overlay-copy-login {
            opacity: 0;
            transform: translate3d(-26px, 0, 0);
            pointer-events: none;
            transition:
                opacity 0.22s ease 0s,
                transform 0.42s var(--ease-curtain) 0s;
        }

        .overlay-copy-register {
            opacity: 0;
            transform: translate3d(26px, 0, 0);
            pointer-events: none;
            transition:
                opacity 0.22s ease 0s,
                transform 0.42s var(--ease-curtain) 0s;
        }

        .auth-card.is-register .overlay-copy-register {
            opacity: 1;
            transform: translate3d(0, 0, 0);
            pointer-events: auto;
            transition:
                opacity 0.42s ease 0.22s,
                transform 0.58s var(--ease-soft) 0.18s;
        }

        .btn-ghost-pill {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 176px;
            height: 42px;
            padding: 0 24px;
            border-radius: 999px;
            border: 1.5px solid rgba(226, 195, 163, 0.62);
            background: rgba(255, 255, 255, 0.08);
            color: #FAF6F1;
            font-family: var(--font-2);
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.14em;
            text-transform: uppercase;
            text-decoration: none;
            cursor: pointer;
            backdrop-filter: blur(4px);
            transition: all 0.25s ease;
        }

        .btn-ghost-pill:hover {
            background: #FAF6F1;
            color: var(--espresso-800);
            border-color: #FAF6F1;
            transform: translateY(-1px);
            box-shadow: 0 10px 22px rgba(0, 0, 0, 0.24);
        }

        .auth-left-foot {
            position: relative;
            z-index: 2;
            margin-top: 34px;
            font-size: 10.5px;
            letter-spacing: 0.2em;
            text-transform: uppercase;
            color: rgba(201, 165, 142, 0.75);
        }

        /* ============================================================
         * MOBILE
         * ============================================================ */
        @media (max-width: 780px) {
            body { padding: 14px; }
            .bg-dots, .corner-arc, .cutout-corner, .auth-left-foot { display: none; }

            .auth-card {
                max-width: 440px;
                height: auto;
                border-radius: 26px;
                display: flex;
                flex-direction: column;
            }

            .auth-overlay-track {
                order: 1;
                position: relative;
                inset: auto;
                height: auto;
                transform: none !important;
                pointer-events: auto;
            }

            .auth-overlay-surface,
            .auth-card.is-register .auth-overlay-surface {
                width: 100%;
                height: auto;
                padding: 34px 24px 36px;
                border-radius: 0 0 54% 54% / 0 0 38px 38px;
                box-shadow: none;
            }

            .auth-brand-name { margin-bottom: 16px; }
            .overlay-copy h1 { font-size: 27px; margin-bottom: 8px; }
            .overlay-copy p { font-size: 13px; margin-bottom: 18px; }
            .btn-ghost-pill { height: 38px; min-width: 152px; font-size: 11.5px; }

            .auth-forms-stage {
                order: 2;
                display: grid;
                height: auto;
                overflow: hidden;
            }

            .auth-form-panel,
            .form-login,
            .form-register {
                position: relative;
                left: auto;
                top: auto;
                width: 100%;
                height: auto;
                grid-area: 1 / 1;
                padding: 30px 24px 34px;
                align-items: stretch;
            }

            .auth-form-wrap,
            .auth-form-wrap.is-wide { max-width: 100%; }

            .auth-form-panel h2,
            .form-register h2 { font-size: 30px; }

            .auth-card.is-register .form-login { transform: translate3d(0, 16px, 0); }
            .form-register { transform: translate3d(0, 16px, 0); }
            .auth-card.is-register .form-register { transform: translate3d(0, 0, 0); }

            .overlay-copy-login { transform: translate3d(0, 0, 0); }
            .auth-card.is-register .overlay-copy-login { transform: translate3d(0, -10px, 0); }
            .overlay-copy-register { transform: translate3d(0, 10px, 0); }
            .auth-card.is-register .overlay-copy-register { transform: translate3d(0, 0, 0); }

            .field-row { grid-template-columns: 1fr; gap: 0; }

            .field-tip,
            .pill-field.tip-right .field-tip {
                left: 14px;
                right: auto;
                max-width: calc(100% - 16px);
                white-space: normal;
            }
            .field-tip::after,
            .pill-field.tip-right .field-tip::after {
                left: 22px;
                right: auto;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            .auth-card *, .auth-card *::before, .auth-card *::after, .bg-slide {
                transition-duration: 0.01ms !important;
                animation-duration: 0.01ms !important;
            }
        }

        /* ============================================================
         * MÀN HÌNH LOADING KHI ĐĂNG NHẬP
         * ============================================================ */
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
        #ynwa-loader.is-active { display: flex; opacity: 1; }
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
        @keyframes ynwaSpin { to { transform: rotate(360deg); } }
        @keyframes ynwaPulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(0.95); }
        }
    </style>
</head>
<body>

<div class="bg-slideshow" id="bgSlideshow" aria-hidden="true">
    <div class="bg-slide active" style="background-image: url('<%= ctx %>/static/images/hotel-1.jpg');"></div>
    <div class="bg-slide" style="background-image: url('<%= ctx %>/static/images/hotel-2.jpg');"></div>
    <div class="bg-slide" style="background-image: url('<%= ctx %>/static/images/hotel-3.jpg');"></div>
    <div class="bg-overlay"></div>
</div>

<div class="auth-card<%= isRegister ? " is-register" : "" %> is-static" id="authCard">

    <svg class="corner-arc corner-arc-tr" viewBox="0 0 112 220" preserveAspectRatio="none" aria-hidden="true">
        <defs>
            <linearGradient id="sandArcGradR" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#C9A58E"/>
                <stop offset="100%" stop-color="#2E2219"/>
            </linearGradient>
        </defs>
        <path d="M 16,0 L 112,0 L 112,216 C 74,142 48,60 16,0 Z" fill="url(#sandArcGradR)"/>
    </svg>

    <svg class="corner-arc corner-arc-tl" viewBox="0 0 112 220" preserveAspectRatio="none" aria-hidden="true">
        <defs>
            <linearGradient id="sandArcGradL" x1="100%" y1="0%" x2="0%" y2="100%">
                <stop offset="0%" stop-color="#C9A58E"/>
                <stop offset="100%" stop-color="#2E2219"/>
            </linearGradient>
        </defs>
        <path d="M 96,0 L 0,0 L 0,216 C 38,142 64,60 96,0 Z" fill="url(#sandArcGradL)"/>
    </svg>

    <div class="auth-overlay-track">
        <div class="auth-overlay-surface">
            <span class="cutout-corner cutout-bl" aria-hidden="true"></span>
            <span class="cutout-corner cutout-br" aria-hidden="true"></span>

            <div class="auth-logo-circle">
                <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M3 21h18"/>
                    <path d="M5 21V7l7-4 7 4v14"/>
                    <path d="M9 9h1M14 9h1M9 13h1M14 13h1"/>
                    <path d="M10 21v-4h4v4"/>
                </svg>
            </div>
            <div class="auth-brand-name">HUCE</div>

            <div class="overlay-copy-stack">
                <div class="overlay-copy overlay-copy-login" id="overlayLogin" aria-hidden="<%= isRegister ? "true" : "false" %>">
                    <h1>Welcome Back!</h1>
                    <p>Đăng nhập để kết nối hệ thống quản lý phòng, đặt chỗ và dịch vụ của khách sạn.</p>
                    <a href="<%= ctx %>/register" class="btn-ghost-pill" onclick="return switchAuthMode(event, 'register')">Đăng ký</a>
                </div>

                <div class="overlay-copy overlay-copy-register" id="overlayRegister" aria-hidden="<%= isRegister ? "false" : "true" %>">
                    <h1>Xin chào!</h1>
                    <p>Tạo tài khoản khách hàng để đặt phòng trực tuyến, theo dõi đơn và xem hóa đơn nhanh chóng.</p>
                    <a href="<%= ctx %>/login" class="btn-ghost-pill" onclick="return switchAuthMode(event, 'login')">Đăng nhập</a>
                </div>
            </div>

            <div class="auth-left-foot">You'll Never Walk Alone &bull; Hotel</div>
        </div>
    </div>

    <div class="auth-forms-stage">

        <!-- FORM ĐĂNG NHẬP -->
        <div class="auth-form-panel form-login" id="panelLogin" aria-hidden="<%= isRegister ? "true" : "false" %>">
            <div class="auth-form-wrap">
                <h2>Đăng nhập</h2>
                <div class="auth-subtitle">Nhập tài khoản của bạn để tiếp tục</div>

                <c:set var="msgLoi" value="${not empty error ? error : loi}" />
                <c:if test="${!isRegister and not empty msgLoi}">
                    <div class="auth-alert" role="alert">
                        <span class="auth-alert-icon" aria-hidden="true">
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round">
                                <line x1="12" y1="8" x2="12" y2="12"/>
                                <line x1="12" y1="16" x2="12.01" y2="16"/>
                            </svg>
                        </span>
                        <span><c:out value="${msgLoi}"/></span>
                    </div>
                </c:if>
                <c:choose>
                    <c:when test="${not empty success or not empty thanhCong}">
                        <div class="auth-alert success" role="status">
                            <span class="auth-alert-icon" aria-hidden="true">
                                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.8" stroke-linecap="round" stroke-linejoin="round">
                                    <polyline points="20 6 9 17 4 12"/>
                                </svg>
                            </span>
                            <span><c:out value="${not empty success ? success : thanhCong}"/></span>
                        </div>
                    </c:when>
                    <c:when test="${param.dk == 'ok'}">
                        <div class="auth-alert success" role="status">
                            <span class="auth-alert-icon" aria-hidden="true">
                                <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.8" stroke-linecap="round" stroke-linejoin="round">
                                    <polyline points="20 6 9 17 4 12"/>
                                </svg>
                            </span>
                            <span>Đăng ký tài khoản thành công! Vui lòng đăng nhập để tiếp tục.</span>
                        </div>
                    </c:when>
                </c:choose>

                <form action="<%= ctx %>/login" method="post" id="loginForm" novalidate>
                    <div class="pill-field">
                        <span class="field-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                <circle cx="12" cy="7" r="4"/>
                            </svg>
                        </span>
                        <input type="text" id="loginUserInput" name="tenDangNhap" placeholder="Tên đăng nhập"
                               value="<c:out value='${!isRegister ? param.tenDangNhap : ""}'/>" autocomplete="username">
                    </div>

                    <div class="pill-field">
                        <span class="field-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                                <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                            </svg>
                        </span>
                        <input type="password" id="loginPwInput" name="matKhau" placeholder="Mật khẩu"
                               autocomplete="current-password">
                        <button type="button" class="toggle-pw" onclick="togglePw('loginPwInput', 'loginEyeIcon')" aria-label="Hiện hoặc ẩn mật khẩu">
                            <svg id="loginEyeIcon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>

                    <div class="auth-forgot">
                        <a href="javascript:void(0)" onclick="toggleForgot()">Quên mật khẩu?</a>
                    </div>

                    <button type="submit" class="btn-submit-pill">Đăng nhập</button>

                    <div id="forgotNotice" aria-hidden="true">
                        <span class="notice-icon" aria-hidden="true">
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round">
                                <line x1="12" y1="16" x2="12" y2="12"/>
                                <line x1="12" y1="8" x2="12.01" y2="8"/>
                            </svg>
                        </span>
                        <span>Vui lòng liên hệ tài khoản Quản lý để được đặt lại mật khẩu.</span>
                    </div>

                    <div class="auth-switch">
                        Chưa có tài khoản khách hàng?
                        <a href="<%= ctx %>/register" onclick="return switchAuthMode(event, 'register')">Đăng ký ngay</a>
                    </div>
                </form>
            </div>
        </div>

        <!-- FORM ĐĂNG KÝ -->
        <div class="auth-form-panel form-register" id="panelRegister" aria-hidden="<%= isRegister ? "false" : "true" %>">
            <div class="auth-form-wrap is-wide">
                <h2>Đăng ký</h2>
                <div class="auth-subtitle">Tạo tài khoản khách hàng mới</div>

                <c:if test="${isRegister and not empty loi}">
                    <div class="auth-alert" id="serverRegAlert" role="alert">
                        <span class="auth-alert-icon" aria-hidden="true">
                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round">
                                <line x1="12" y1="8" x2="12" y2="12"/>
                                <line x1="12" y1="16" x2="12.01" y2="16"/>
                            </svg>
                        </span>
                        <span><c:out value="${loi}"/></span>
                    </div>
                </c:if>

                <form action="<%= ctx %>/register" method="post" id="registerForm" novalidate>
                    <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">

                    <div class="field-row">
                        <div class="pill-field">
                            <span class="field-icon">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                    <circle cx="12" cy="7" r="4"/>
                                </svg>
                            </span>
                            <input type="text" id="regHoTenInput" name="hoTen" placeholder="Họ và tên *"
                                   value="<c:out value='${param.hoTen}'/>" autocomplete="name">
                        </div>

                        <div class="pill-field tip-right">
                            <span class="field-icon">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.7 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.91.34 1.85.57 2.81.7A2 2 0 0 1 22 16.92z"/>
                                </svg>
                            </span>
                            <input type="tel" id="sdtInput" name="sdt" placeholder="Số điện thoại *"
                                   value="<c:out value='${param.sdt}'/>" maxlength="10"
                                   inputmode="numeric" autocomplete="tel">
                        </div>
                    </div>

                    <div class="pill-field">
                        <span class="field-icon">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="2" y="4" width="20" height="16" rx="2"/>
                                <path d="m22 7-10 5L2 7"/>
                            </svg>
                        </span>
                        <input type="email" id="regEmailInput" name="email" placeholder="Email (không bắt buộc)"
                               value="<c:out value='${param.email}'/>" autocomplete="email">
                    </div>

                    <div class="pill-field">
                        <span class="field-icon">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="8" r="4"/>
                                <path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"/>
                            </svg>
                        </span>
                        <input type="text" id="regUserInput" name="tenDangNhap" placeholder="Tên đăng nhập *"
                               value="<c:out value='${isRegister ? param.tenDangNhap : ""}'/>" autocomplete="username">
                    </div>

                    <div class="field-row">
                        <div class="pill-field has-toggle">
                            <span class="field-icon">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                                    <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                                </svg>
                            </span>
                            <input type="password" id="regPwInput" name="matKhau" placeholder="Mật khẩu *"
                                   autocomplete="new-password">
                            <button type="button" class="toggle-pw" onclick="togglePw('regPwInput', 'regEye1')" aria-label="Hiện hoặc ẩn mật khẩu">
                                <svg id="regEye1" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                    <circle cx="12" cy="12" r="3"/>
                                </svg>
                            </button>
                        </div>

                        <div class="pill-field has-toggle tip-right">
                            <span class="field-icon">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                                    <path d="m9 12 2 2 4-4"/>
                                </svg>
                            </span>
                            <input type="password" id="regPwConfirmInput" name="xacNhanMatKhau" placeholder="Nhập lại mật khẩu *"
                                   autocomplete="new-password">
                            <button type="button" class="toggle-pw" onclick="togglePw('regPwConfirmInput', 'regEye2')" aria-label="Hiện hoặc ẩn mật khẩu nhập lại">
                                <svg id="regEye2" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                    <circle cx="12" cy="12" r="3"/>
                                </svg>
                            </button>
                        </div>
                    </div>

                    <div class="auth-hint">SĐT gồm 10 chữ số bắt đầu bằng 0 &bull; Mật khẩu tối thiểu 6 ký tự.</div>

                    <button type="submit" class="btn-submit-pill">Đăng ký</button>

                    <div class="auth-switch">
                        Đã có tài khoản?
                        <a href="<%= ctx %>/login" onclick="return switchAuthMode(event, 'login')">Đăng nhập</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<div class="bg-dots" id="bgDots" aria-label="Chuyển ảnh nền"></div>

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
    var authCard = document.getElementById('authCard');
    var panelLogin = document.getElementById('panelLogin');
    var panelRegister = document.getElementById('panelRegister');
    var overlayLogin = document.getElementById('overlayLogin');
    var overlayRegister = document.getElementById('overlayRegister');
    var focusTimer = null;

    function togglePw(inputId, iconId) {
        var inp = document.getElementById(inputId);
        var icon = document.getElementById(iconId);
        if (!inp || !icon) return;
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
        if (!el) return;
        var open = el.classList.toggle('is-open');
        el.setAttribute('aria-hidden', open ? 'false' : 'true');
    }

    /* ============================================================
     * TOOLTIP BÁO LỖI CUSTOM THAY CHO CẢNH BÁO TRÌNH DUYỆT
     * ============================================================ */
    function clearFieldError(input) {
        if (!input) return;
        input.removeAttribute('aria-invalid');
        var wrap = input.closest('.pill-field');
        if (!wrap) return;
        wrap.classList.remove('has-error', 'is-shaking');
        var tip = wrap.querySelector('.field-tip');
        if (tip && tip.parentNode) tip.parentNode.removeChild(tip);
    }

    function clearAllFieldErrors(scope) {
        var root = scope || document;
        var inputs = root.querySelectorAll('.pill-field input');
        for (var i = 0; i < inputs.length; i++) {
            clearFieldError(inputs[i]);
        }
    }

    function showFieldError(input, message) {
        if (!input) return;
        var wrap = input.closest('.pill-field');
        if (!wrap) return;

        var form = input.closest('form');
        if (form) clearAllFieldErrors(form);

        input.setAttribute('aria-invalid', 'true');
        wrap.classList.add('has-error');

        var tip = document.createElement('div');
        tip.className = 'field-tip';
        tip.setAttribute('role', 'alert');

        var iconWrap = document.createElement('span');
        iconWrap.className = 'field-tip-icon';
        iconWrap.setAttribute('aria-hidden', 'true');
        iconWrap.innerHTML =
            '<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.7" stroke-linecap="round" stroke-linejoin="round">'
            + '<line x1="12" y1="8" x2="12" y2="12"/>'
            + '<line x1="12" y1="16" x2="12.01" y2="16"/>'
            + '</svg>';

        var textSpan = document.createElement('span');
        textSpan.textContent = message;

        tip.appendChild(iconWrap);
        tip.appendChild(textSpan);
        tip.addEventListener('click', function () {
            clearFieldError(input);
            input.focus({ preventScroll: true });
        });

        wrap.appendChild(tip);

        // Ép reflow để bấm gửi lại vẫn rung mượt
        wrap.classList.remove('is-shaking');
        void wrap.offsetWidth;
        wrap.classList.add('is-shaking');

        input.focus({ preventScroll: true });
    }

    function setTabState(container, enabled) {
        if (!container) return;
        container.setAttribute('aria-hidden', enabled ? 'false' : 'true');
        var nodes = container.querySelectorAll('input, button, a');
        for (var i = 0; i < nodes.length; i++) {
            if (enabled) {
                nodes[i].removeAttribute('tabindex');
            } else {
                nodes[i].setAttribute('tabindex', '-1');
            }
        }
    }

    function applyAuthMode(mode, pushUrl, shouldFocus) {
        var isReg = (mode === 'register');
        clearAllFieldErrors(authCard);

        if (isReg) {
            authCard.classList.add('is-register');
            document.title = "Đăng ký tài khoản - YOU'LL NEVER WALK ALONE HOTEL";
        } else {
            authCard.classList.remove('is-register');
            document.title = "Đăng nhập - YOU'LL NEVER WALK ALONE HOTEL";
        }

        setTabState(panelLogin, !isReg);
        setTabState(overlayLogin, !isReg);
        setTabState(panelRegister, isReg);
        setTabState(overlayRegister, isReg);

        if (pushUrl && window.history && window.history.pushState) {
            var targetUrl = isReg ? '<%= ctx %>/register' : '<%= ctx %>/login';
            if (window.location.pathname !== targetUrl) {
                try {
                    window.history.pushState({ mode: mode }, '', targetUrl);
                } catch (err) {}
            }
        }

        if (shouldFocus) {
            clearTimeout(focusTimer);
            focusTimer = setTimeout(function () {
                var target = document.getElementById(isReg ? 'regHoTenInput' : 'loginUserInput');
                if (target) target.focus({ preventScroll: true });
            }, 460);
        }
    }

    function switchAuthMode(e, mode) {
        if (e && (e.ctrlKey || e.metaKey || e.shiftKey || e.button === 1)) {
            return true;
        }
        if (e) e.preventDefault();
        applyAuthMode(mode, true, true);
        return false;
    }

    (function () {
        var startMode = authCard.classList.contains('is-register') ? 'register' : 'login';
        applyAuthMode(startMode, false, false);
        var firstInput = document.getElementById(startMode === 'register' ? 'regHoTenInput' : 'loginUserInput');
        if (firstInput && window.innerWidth > 780) {
            firstInput.focus({ preventScroll: true });
        }

        if (window.requestAnimationFrame) {
            window.requestAnimationFrame(function () {
                window.requestAnimationFrame(function () {
                    authCard.classList.remove('is-static');
                });
            });
        } else {
            authCard.classList.remove('is-static');
        }
    })();

    window.addEventListener('popstate', function (e) {
        var mode = (e.state && e.state.mode)
            ? e.state.mode
            : (window.location.pathname.endsWith('/register') ? 'register' : 'login');
        applyAuthMode(mode, false, false);
    });

    // Tự xóa tooltip khi người dùng bắt đầu nhập lại
    (function () {
        var allInputs = authCard.querySelectorAll('.pill-field input');
        for (var i = 0; i < allInputs.length; i++) {
            allInputs[i].addEventListener('input', function () {
                clearFieldError(this);
            });
        }
    })();

    // Kiểm tra form Đăng nhập + bật loading chỉ khi hợp lệ
    (function () {
        var loader = document.getElementById('ynwa-loader');
        var loginForm = document.getElementById('loginForm');
        var userInput = document.getElementById('loginUserInput');
        var pwInput = document.getElementById('loginPwInput');
        var KEY = 'ynwa_just_logged_in';

        function resetLoader() {
            try { sessionStorage.removeItem(KEY); } catch (e) {}
            if (loader) {
                loader.classList.remove('is-active');
                loader.setAttribute('aria-hidden', 'true');
            }
        }

        resetLoader();
        window.addEventListener('pageshow', resetLoader);

        if (loginForm) {
            loginForm.addEventListener('submit', function (e) {
                if (userInput && userInput.value.trim() === '') {
                    e.preventDefault();
                    showFieldError(userInput, 'Vui lòng nhập tên đăng nhập');
                    return;
                }
                if (pwInput && pwInput.value === '') {
                    e.preventDefault();
                    showFieldError(pwInput, 'Vui lòng nhập mật khẩu');
                    return;
                }
                if (loader) {
                    try { sessionStorage.setItem(KEY, '1'); } catch (err) {}
                    loader.classList.add('is-active');
                    loader.setAttribute('aria-hidden', 'false');
                }
            });
        }
    })();

    // Kiểm tra form Đăng ký với tooltip đồng bộ
    (function () {
        var form = document.getElementById('registerForm');
        var hoTen = document.getElementById('regHoTenInput');
        var sdt = document.getElementById('sdtInput');
        var email = document.getElementById('regEmailInput');
        var user = document.getElementById('regUserInput');
        var pw = document.getElementById('regPwInput');
        var pwConfirm = document.getElementById('regPwConfirmInput');
        var serverAlert = document.getElementById('serverRegAlert');

        if (sdt) {
            sdt.addEventListener('input', function () {
                this.value = this.value.replace(/\D/g, '').slice(0, 10);
            });
        }

        if (pw) {
            pw.addEventListener('input', function () {
                if (pwConfirm && pwConfirm.getAttribute('aria-invalid') === 'true') {
                    clearFieldError(pwConfirm);
                }
            });
        }

        if (form) {
            form.addEventListener('submit', function (e) {
                if (serverAlert) serverAlert.style.display = 'none';

                if (hoTen && hoTen.value.trim() === '') {
                    e.preventDefault();
                    showFieldError(hoTen, 'Vui lòng nhập họ và tên');
                    return;
                }
                if (sdt && sdt.value.trim() === '') {
                    e.preventDefault();
                    showFieldError(sdt, 'Vui lòng nhập số điện thoại');
                    return;
                }
                if (sdt && !/^0\d{9}$/.test(sdt.value.trim())) {
                    e.preventDefault();
                    showFieldError(sdt, 'SĐT gồm 10 chữ số, bắt đầu bằng 0');
                    return;
                }
                if (email && email.value.trim() !== '' && !/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email.value.trim())) {
                    e.preventDefault();
                    showFieldError(email, 'Email chưa đúng định dạng');
                    return;
                }
                if (user && user.value.trim() === '') {
                    e.preventDefault();
                    showFieldError(user, 'Vui lòng nhập tên đăng nhập');
                    return;
                }
                if (pw && pw.value === '') {
                    e.preventDefault();
                    showFieldError(pw, 'Vui lòng nhập mật khẩu');
                    return;
                }
                if (pw && pw.value.length < 6) {
                    e.preventDefault();
                    showFieldError(pw, 'Mật khẩu cần tối thiểu 6 ký tự');
                    return;
                }
                if (pwConfirm && pwConfirm.value === '') {
                    e.preventDefault();
                    showFieldError(pwConfirm, 'Vui lòng nhập lại mật khẩu');
                    return;
                }
                if (pw && pwConfirm && pw.value !== pwConfirm.value) {
                    e.preventDefault();
                    showFieldError(pwConfirm, 'Mật khẩu nhập lại chưa khớp');
                }
            });
        }
    })();

    // Slideshow nền khách sạn mờ
    (function () {
        var slides = document.querySelectorAll('#bgSlideshow .bg-slide');
        var dotsWrap = document.getElementById('bgDots');
        if (slides.length <= 1) return;

        var current = 0;
        var intervalMs = 5500;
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
</script>
</body>
</html>
