<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String vaiTro = (currentUser != null && currentUser.getVaiTro() != null) ? currentUser.getVaiTro() : "";
    boolean quanLy = "QUAN_LY".equals(vaiTro);
    boolean khachHang = "KHACH_HANG".equals(vaiTro);
    String ctx = request.getContextPath();
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
    String vaiTroLabel = quanLy ? "Quản lý" : (khachHang ? "Khách hàng" : "Lễ tân");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Hồ sơ của tôi - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        /* Thông báo */
        .alert-box {
            display: flex;
            align-items: center;
            gap: 10px;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 16px;
            font-size: 13.5px;
            font-weight: 500;
        }
        .alert-err {
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
        }
        .alert-ok {
            background: var(--ok-bg, #E8F8EE);
            color: var(--ok-text, #166534);
            border: 1px solid #B7E4C7;
        }

        /* Thẻ header hồ sơ */
        .profile-hero {
            background: linear-gradient(135deg, #2A1E16 0%, var(--espresso-900, #1F1712) 100%);
            border: 1px solid rgba(201, 165, 142, 0.22);
            border-radius: 16px;
            padding: 24px 28px;
            margin-bottom: 22px;
            box-shadow: var(--shadow-md);
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 18px;
            color: #FAF6F1;
        }
        .hero-left {
            display: flex;
            align-items: center;
            gap: 18px;
            min-width: 0;
        }
        .hero-avatar {
            width: 68px;
            height: 68px;
            border-radius: 50%;
            flex-shrink: 0;
            background: linear-gradient(135deg, var(--sand-400, #C9A58E) 0%, var(--sand-600, #8E6540) 100%);
            border: 3px solid rgba(255, 255, 255, 0.2);
            color: #FFFFFF;
            font-family: var(--font-2);
            font-size: 28px;
            font-weight: 800;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .hero-info {
            display: flex;
            flex-direction: column;
            gap: 5px;
            min-width: 0;
        }
        .hero-name {
            font-family: var(--font-2);
            font-size: 22px;
            font-weight: 800;
            color: #FFFFFF;
            margin: 0;
            line-height: 1.2;
        }
        .hero-meta {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
            font-size: 13px;
            color: rgba(250, 246, 241, 0.78);
        }
        .role-pill {
            padding: 3px 10px;
            border-radius: 999px;
            background: rgba(201, 165, 142, 0.2);
            border: 1px solid rgba(201, 165, 142, 0.45);
            color: var(--sand-400, #E5CBB5);
            font-size: 11.5px;
            font-weight: 700;
            letter-spacing: 0.03em;
        }
        .hero-contacts {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }
        .contact-chip {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 7px 13px;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.07);
            border: 1px solid rgba(201, 165, 142, 0.22);
            font-size: 12.5px;
            color: #FAF6F1;
        }

        /* Bố cục 2 cột */
        .profile-grid {
            display: grid;
            grid-template-columns: 1.3fr 1fr;
            gap: 20px;
            align-items: start;
        }
        .card-head {
            display: flex;
            align-items: center;
            gap: 10px;
            padding-bottom: 14px;
            margin-bottom: 18px;
            border-bottom: 1px solid var(--border-hairline);
        }
        .card-head-icon {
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
        .card-head h3 {
            margin: 0;
            font-family: var(--font-2);
            font-size: 16.5px;
            font-weight: 700;
            color: var(--espresso-900);
        }

        .form-stack {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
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
        .field-hint {
            font-size: 11.8px;
            color: var(--text-muted);
            font-weight: 400;
        }
        .form-field input {
            width: 100%;
            height: 43px;
            padding: 0 14px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            font-family: var(--font-1);
            font-size: 14px;
            background: #FCFAF7;
            color: var(--espresso-900);
            outline: none;
            transition: var(--transition);
            box-sizing: border-box;
        }
        .form-field input:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }

        /* Ô mật khẩu kèm nút mắt */
        .pw-wrap {
            position: relative;
            display: flex;
            align-items: center;
        }
        .pw-wrap input {
            padding-right: 44px;
        }
        .pw-toggle {
            position: absolute;
            right: 8px;
            width: 30px;
            height: 30px;
            padding: 0;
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

        .form-foot {
            margin-top: 6px;
            padding-top: 14px;
            border-top: 1px solid var(--border-hairline);
            display: flex;
            justify-content: flex-end;
        }
        .btn-primary-ynwa {
            height: 42px;
            padding: 0 24px;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13.5px;
            font-weight: 700;
            text-transform: none;
            letter-spacing: 0.01em;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.24);
            transition: var(--transition);
        }
        .btn-primary-ynwa:hover {
            background: var(--espresso-800);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.24);
        }
        .btn-dark-ynwa {
            height: 42px;
            padding: 0 24px;
            border-radius: 10px;
            border: none;
            background: var(--espresso-800);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13.5px;
            font-weight: 700;
            text-transform: none;
            letter-spacing: 0.01em;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(26, 19, 14, 0.2);
            transition: var(--transition);
        }
        .btn-dark-ynwa:hover {
            background: var(--sand-600);
            color: #FFFFFF;
            transform: translateY(-1px);
        }

        @media (max-width: 960px) {
            .profile-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Hồ sơ của tôi</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <%= vaiTroLabel %></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${param.ok == 'hoso'}">
                <div class="alert-box alert-ok">Đã lưu hồ sơ thành công.</div>
            </c:if>
            <c:if test="${param.ok == 'matkhau'}">
                <div class="alert-box alert-ok">Đã đổi mật khẩu thành công.</div>
            </c:if>

            <div class="profile-hero">
                <div class="hero-left">
                    <div class="hero-avatar"><%= chuDau %></div>
                    <div class="hero-info">
                        <h3 class="hero-name">
                            <c:choose>
                                <c:when test="${not empty hoSo and not empty hoSo.hoTen}"><c:out value="${hoSo.hoTen}"/></c:when>
                                <c:otherwise><c:out value="${sessionScope.user.tenDangNhap}"/></c:otherwise>
                            </c:choose>
                        </h3>
                        <div class="hero-meta">
                            <span>Tài khoản: <strong><c:out value="${sessionScope.user.tenDangNhap}"/></strong></span>
                            <span class="role-pill"><%= vaiTroLabel %></span>
                        </div>
                    </div>
                </div>

                <c:if test="${not empty hoSo}">
                    <div class="hero-contacts">
                        <c:if test="${not empty hoSo.sdt}">
                            <span class="contact-chip">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M22 16.9v3a2 2 0 0 1-2.2 2 19.8 19.8 0 0 1-8.6-3.1 19.5 19.5 0 0 1-6-6 19.8 19.8 0 0 1-3.1-8.7A2 2 0 0 1 4.1 2h3a2 2 0 0 1 2 1.7c.1 1 .4 1.9.7 2.8a2 2 0 0 1-.5 2.1L8.1 9.9a16 16 0 0 0 6 6l1.3-1.3a2 2 0 0 1 2.1-.4c.9.3 1.9.6 2.8.7A2 2 0 0 1 22 16.9z"/>
                                </svg>
                                <c:out value="${hoSo.sdt}"/>
                            </span>
                        </c:if>
                        <c:if test="${laKhach and not empty hoSo.email}">
                            <span class="contact-chip">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="2" y="4" width="20" height="16" rx="2"/><path d="M22 7l-10 6L2 7"/>
                                </svg>
                                <c:out value="${hoSo.email}"/>
                            </span>
                        </c:if>
                    </div>
                </c:if>
            </div>

            <div class="profile-grid">

                <!-- Cột trái: Thông tin cá nhân -->
                <div class="panel">
                    <div class="card-head">
                        <div class="card-head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="8" r="4"/><path d="M4 20a8 8 0 0 1 16 0"/>
                            </svg>
                        </div>
                        <h3>Thông tin cá nhân</h3>
                    </div>

                    <c:if test="${not empty loi}">
                        <div class="alert-box alert-err"><c:out value="${loi}"/></div>
                    </c:if>

                    <c:if test="${empty hoSo}">
                        <p style="color: var(--text-muted); font-size: 13.5px; margin: 0;">Không tìm thấy dữ liệu hồ sơ cho tài khoản này.</p>
                    </c:if>

                    <c:if test="${not empty hoSo}">
                        <form action="${base}" method="post" class="form-stack">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="action" value="luuhoso">

                            <div class="form-field">
                                <label for="hoTen">Họ tên *</label>
                                <input type="text" id="hoTen" name="hoTen" maxlength="100"
                                       value="<c:out value='${hoSo.hoTen}'/>" required>
                            </div>

                            <div class="form-field">
                                <label for="sdt">Số điện thoại</label>
                                <input type="text" id="sdt" name="sdt" maxlength="10"
                                       value="<c:out value='${hoSo.sdt}'/>" placeholder="VD: 0912345678">
                                <span class="field-hint">10 số, bắt đầu bằng 0</span>
                            </div>

                            <c:if test="${laKhach}">
                                <div class="form-field">
                                    <label for="email">Email</label>
                                    <input type="text" id="email" name="email" maxlength="100"
                                           value="<c:out value='${hoSo.email}'/>" placeholder="VD: ten@example.com">
                                </div>

                                <div class="form-field">
                                    <label for="diaChi">Địa chỉ</label>
                                    <input type="text" id="diaChi" name="diaChi" maxlength="255"
                                           value="<c:out value='${hoSo.diaChi}'/>" placeholder="Nhập địa chỉ liên hệ">
                                </div>
                            </c:if>

                            <div class="form-foot">
                                <button type="submit" class="btn-primary-ynwa">Lưu hồ sơ</button>
                            </div>
                        </form>
                    </c:if>
                </div>

                <!-- Cột phải: Đổi mật khẩu -->
                <div class="panel">
                    <div class="card-head">
                        <div class="card-head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="4" y="11" width="16" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4"/>
                            </svg>
                        </div>
                        <h3>Đổi mật khẩu</h3>
                    </div>

                    <c:if test="${not empty loiMatKhau}">
                        <div class="alert-box alert-err"><c:out value="${loiMatKhau}"/></div>
                    </c:if>

                    <form action="${base}" method="post" autocomplete="off" class="form-stack">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="doimatkhau">

                        <div class="form-field">
                            <label for="matKhauCu">Mật khẩu cũ *</label>
                            <div class="pw-wrap">
                                <input type="password" id="matKhauCu" name="matKhauCu" autocomplete="current-password" required>
                                <button type="button" class="pw-toggle" onclick="togglePw('matKhauCu', this)" aria-label="Hiện hoặc ẩn mật khẩu">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>
                                    </svg>
                                </button>
                            </div>
                        </div>

                        <div class="form-field">
                            <label for="matKhauMoi">Mật khẩu mới *</label>
                            <div class="pw-wrap">
                                <input type="password" id="matKhauMoi" name="matKhauMoi" minlength="6" maxlength="72" autocomplete="new-password" required>
                                <button type="button" class="pw-toggle" onclick="togglePw('matKhauMoi', this)" aria-label="Hiện hoặc ẩn mật khẩu">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>
                                    </svg>
                                </button>
                            </div>
                            <span class="field-hint">Tối thiểu 6 ký tự, tối đa 72 ký tự</span>
                        </div>

                        <div class="form-field">
                            <label for="nhapLai">Nhập lại mật khẩu mới *</label>
                            <div class="pw-wrap">
                                <input type="password" id="nhapLai" name="nhapLai" minlength="6" maxlength="72" autocomplete="new-password" required>
                                <button type="button" class="pw-toggle" onclick="togglePw('nhapLai', this)" aria-label="Hiện hoặc ẩn mật khẩu">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>
                                    </svg>
                                </button>
                            </div>
                        </div>

                        <div class="form-foot">
                            <button type="submit" class="btn-dark-ynwa">Đổi mật khẩu</button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>

</div>

<script>
    function togglePw(id, btn) {
        var inp = document.getElementById(id);
        if (!inp) return;
        var isHidden = inp.type === 'password';
        inp.type = isHidden ? 'text' : 'password';
        btn.style.color = isHidden ? 'var(--sand-600)' : 'var(--text-muted)';
    }
</script>
</body>
</html>
