<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Đăng nhập - YOU'LL NEVER WALK ALONE HOTEL</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    </head>
    <body class="login-page">

        <div class="login-box">
            <div class="logo">
                <h1>YOU'LL NEVER WALK ALONE  </h1>
                <span>HOTEL</span>
            </div>

            <h2>ĐĂNG NHẬP</h2>

            <% if (request.getAttribute("loi") != null) { %>
                <p class="login-error"><%= request.getAttribute("loi") %></p>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/login">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <label for="tenDangNhap">Tên đăng nhập</label>
                <input type="text" id="tenDangNhap" name="tenDangNhap" required autofocus>

                <label for="matKhau">Mật khẩu</label>
                <input type="password" id="matKhau" name="matKhau" required>

                <button type="submit">ĐĂNG NHẬP</button>
            </form>
        </div>
<style>
/* 1. Quầng sáng ấm trôi nhẹ trên nền tối */
body {
    position: relative;
    overflow-x: hidden;
}

body::before {
    content: "";
    position: fixed;
    inset: -25%;
    background: radial-gradient(circle at 30% 35%, rgba(197, 168, 128, 0.14), transparent 50%),
                radial-gradient(circle at 75% 70%, rgba(140, 108, 68, 0.12), transparent 55%);
    animation: ambientDrift 12s ease-in-out infinite alternate;
    pointer-events: none;
    z-index: 0;
}

@keyframes ambientDrift {
    0%   { transform: translate(-3%, -2%) scale(1); }
    100% { transform: translate(3%, 3%) scale(1.06); }
}

/* 2. Hiệu ứng trôi lên + rõ nét dần (không đụng tới transform căn giữa của thẻ) */
@keyframes smoothRise {
    0% {
        opacity: 0;
        translate: 0 24px;
        filter: blur(5px);
    }
    100% {
        opacity: 1;
        translate: 0 0;
        filter: blur(0);
    }
}

@keyframes alertShake {
    0%, 100% { translate: 0 0; }
    20%, 60% { translate: -6px 0; }
    40%, 80% { translate: 6px 0; }
}

.ynwa-card-enter {
    position: relative;
    z-index: 1;
    animation: smoothRise 0.85s cubic-bezier(0.16, 1, 0.3, 1) both;
    transition: opacity 0.4s ease, translate 0.4s ease, box-shadow 0.4s ease;
}

.ynwa-card-enter:hover {
    box-shadow: 0 22px 50px rgba(0, 0, 0, 0.45) !important;
}

.ynwa-card-exit {
    opacity: 0 !important;
    translate: 0 -14px !important;
}

.ynwa-stagger {
    opacity: 0;
    animation: smoothRise 0.75s cubic-bezier(0.16, 1, 0.3, 1) forwards;
}

.ynwa-shake {
    animation: alertShake 0.42s ease-in-out;
}

/* 3. Ô nhập liệu sáng viền mượt khi focus */
form input[type="text"],
form input[type="password"] {
    transition: border-color 0.3s ease, box-shadow 0.3s ease, background-color 0.3s ease !important;
}

form input[type="text"]:focus,
form input[type="password"]:focus {
    outline: none !important;
    border-color: #c5a880 !important;
    background-color: #ffffff !important;
    box-shadow: 0 0 0 3.5px rgba(197, 168, 128, 0.25) !important;
}

/* 4. Nút ĐĂNG NHẬP có vệt sáng lướt ngang */
form button[type="submit"],
form input[type="submit"] {
    position: relative;
    overflow: hidden;
    transition: translate 0.25s ease, box-shadow 0.3s ease, filter 0.3s ease !important;
    cursor: pointer;
}

form button[type="submit"]::after {
    content: "";
    position: absolute;
    top: 0;
    left: -120%;
    width: 70%;
    height: 100%;
    background: linear-gradient(120deg, transparent, rgba(255, 255, 255, 0.38), transparent);
    transition: left 0.65s cubic-bezier(0.16, 1, 0.3, 1);
}

form button[type="submit"]:hover {
    translate: 0 -2px;
    box-shadow: 0 8px 20px rgba(197, 168, 128, 0.38);
    filter: brightness(0.97);
}

form button[type="submit"]:hover::after {
    left: 140%;
}

form button[type="submit"]:active {
    translate: 0 0;
}

/* Nút con mắt hiện/ẩn mật khẩu */
.pw-field-wrap {
    position: relative;
    display: flex;
    align-items: center;
    width: 100%;
}

.pw-field-wrap input {
    padding-right: 38px !important;
}

.pw-toggle-btn {
    position: absolute;
    right: 10px;
    background: none !important;
    border: none !important;
    width: auto !important;
    padding: 4px !important;
    margin: 0 !important;
    cursor: pointer;
    color: #888;
    display: flex;
    align-items: center;
    transition: color 0.25s ease, transform 0.2s ease;
}

.pw-toggle-btn:hover {
    color: #222;
    transform: scale(1.1);
}
</style>

<script>
document.addEventListener("DOMContentLoaded", function () {
    const form = document.querySelector("form");
    if (!form) return;

    // Tìm đúng khung thẻ trắng bao ngoài form
    let card = form.parentElement;
    while (card && card.parentElement && card.parentElement.tagName !== "BODY") {
        const bg = getComputedStyle(card).backgroundColor;
        if (bg && bg !== "rgba(0, 0, 0, 0)" && bg !== "transparent") break;
        card = card.parentElement;
    }

    if (card && card.tagName !== "BODY") {
        card.classList.add("ynwa-card-enter");

        // Cho từng khối bên trong thẻ xuất hiện nối đuôi nhau
        const blocks = [
            ...Array.from(card.children).filter(el => el !== form),
            ...Array.from(form.children).filter(el => el.type !== "hidden")
        ];
        blocks.forEach((el, idx) => {
            el.classList.add("ynwa-stagger");
            el.style.animationDelay = (0.08 + idx * 0.08) + "s";
        });
    }

    // Rung nhẹ nếu có thông báo sai tài khoản/mật khẩu
    const alertBox = document.querySelector(".alert, .error, [class*='error'], [class*='alert']");
    if (alertBox && alertBox.textContent.trim() !== "") {
        alertBox.classList.add("ynwa-shake");
    }

    // Thêm nút hiện/ẩn mật khẩu
    const pwInput = form.querySelector("input[type='password']");
    if (pwInput && !pwInput.parentElement.classList.contains("pw-field-wrap")) {
        const wrapper = document.createElement("div");
        wrapper.className = "pw-field-wrap";
        pwInput.parentNode.insertBefore(wrapper, pwInput);
        wrapper.appendChild(pwInput);

        const toggleBtn = document.createElement("button");
        toggleBtn.type = "button";
        toggleBtn.className = "pw-toggle-btn";
        toggleBtn.innerHTML = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>';

        toggleBtn.addEventListener("click", function () {
            const isHidden = pwInput.type === "password";
            pwInput.type = isHidden ? "text" : "password";
            toggleBtn.style.color = isHidden ? "#b08d57" : "#888";
        });

        wrapper.appendChild(toggleBtn);
    }

    // Hiệu ứng thu gọn mượt khi bấm Đăng nhập
    form.addEventListener("submit", function () {
        const submitBtn = form.querySelector("button[type='submit'], input[type='submit']");
        if (submitBtn && submitBtn.tagName === "BUTTON") {
            submitBtn.textContent = "ĐANG ĐĂNG NHẬP...";
        }
        if (card) {
            card.classList.add("ynwa-card-exit");
        }
    });
});
</script>
    </body>
</html>