<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String baseUrl = prefix + "/nhanvien";
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "Q";
%>
<c:set var="laThemMoi" value="${empty nhanVien or nhanVien.id == 0}"/>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${laThemMoi ? 'Thêm lễ tân mới' : 'Sửa thông tin nhân viên'} - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            margin-bottom: 20px;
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
            font-size: 17px;
            font-weight: 700;
            color: var(--espresso-900);
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px 20px;
            margin-bottom: 22px;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 0;
        }
        .form-field label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .field-hint {
            font-size: 11.8px;
            color: var(--text-muted);
        }
        .field-hint.is-err {
            color: #B42318;
            font-weight: 600;
        }
        .field-hint.is-ok {
            color: #166534;
            font-weight: 600;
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
        .form-field input[readonly] {
            background: var(--sand-50);
            color: var(--text-muted);
            cursor: not-allowed;
        }
        .form-field input[readonly]:focus {
            border-color: var(--sand-200);
            box-shadow: none;
        }

        /* Ô mật khẩu kèm nút ẩn/hiện */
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

        .form-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            padding-top: 16px;
            border-top: 1px solid var(--border-hairline);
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
            display: inline-flex;
            align-items: center;
            justify-content: center;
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
        .btn-outline-ynwa {
            height: 36px;
            padding: 0 14px;
            border-radius: 9px;
            border: 1.5px solid var(--sand-200);
            background: var(--sand-50);
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-outline-ynwa:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }
        .btn-outline-ynwa.btn-lg {
            height: 42px;
            padding: 0 20px;
            border-radius: 10px;
        }

        .alert-loi {
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            font-size: 13.5px;
            font-weight: 500;
        }

        @media (max-width: 720px) {
            .form-grid {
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
            <h2>${laThemMoi ? 'Thêm lễ tân mới' : 'Sửa thông tin nhân viên'}</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; Quản lý</span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">
            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                                <circle cx="9" cy="7" r="4"/>
                                <line x1="19" y1="8" x2="19" y2="14"/>
                                <line x1="22" y1="11" x2="16" y2="11"/>
                            </svg>
                        </div>
                        <h3>
                            <c:choose>
                                <c:when test="${laThemMoi}">Thông tin lễ tân mới</c:when>
                                <c:otherwise>Cập nhật nhân viên: <c:out value="${nhanVien.hoTen}"/></c:otherwise>
                            </c:choose>
                        </h3>
                    </div>
                    <a href="<%= baseUrl %>" class="btn-outline-ynwa">&laquo; Về danh sách nhân viên</a>
                </div>

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>

                <form id="nvForm" method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                    <input type="hidden" name="action" value="luu">
                    <c:choose>
                        <c:when test="${laThemMoi}">
                            <input type="hidden" name="id" value="">
                        </c:when>
                        <c:otherwise>
                            <input type="hidden" name="id" value="<c:out value='${nhanVien.id}'/>">
                        </c:otherwise>
                    </c:choose>

                    <div class="form-grid">
                        <div class="form-field">
                            <label for="tenDangNhap">Tên đăng nhập${laThemMoi ? ' *' : ''}</label>
                            <c:choose>
                                <c:when test="${laThemMoi}">
                                    <input type="text" id="tenDangNhap" name="tenDangNhap" value="<c:out value='${nhanVien.tenDangNhap}'/>" minlength="4" maxlength="50" placeholder="VD: letan02" required>
                                    <span class="field-hint">Từ 4 đến 50 ký tự</span>
                                </c:when>
                                <c:otherwise>
                                    <input type="text" id="tenDangNhap" value="<c:out value='${nhanVien.tenDangNhap}'/>" readonly>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="form-field">
                            <label for="hoTen">Họ tên nhân viên *</label>
                            <input type="text" id="hoTen" name="hoTen" value="<c:out value='${nhanVien.hoTen}'/>" maxlength="100" placeholder="Nhập họ và tên đầy đủ" required>
                        </div>

                        <c:if test="${laThemMoi}">
                            <div class="form-field">
                                <label for="matKhau">Mật khẩu *</label>
                                <div class="pw-wrap">
                                    <input type="password" id="matKhau" name="matKhau" minlength="6" maxlength="72" placeholder="Tối thiểu 6 ký tự" autocomplete="new-password" required>
                                    <button type="button" class="pw-toggle" onclick="togglePw('matKhau', this)" aria-label="Hiện mật khẩu">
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
                                <label for="xacNhanMatKhau">Nhập lại mật khẩu *</label>
                                <div class="pw-wrap">
                                    <input type="password" id="xacNhanMatKhau" name="xacNhanMatKhau" minlength="6" maxlength="72" placeholder="Nhập lại đúng mật khẩu trên" autocomplete="new-password" required>
                                    <button type="button" class="pw-toggle" onclick="togglePw('xacNhanMatKhau', this)" aria-label="Hiện mật khẩu nhập lại">
                                        <svg class="icon-eye" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>
                                        </svg>
                                        <svg class="icon-eye-off" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:none;">
                                            <path d="M9.88 9.88a3 3 0 1 0 4.24 4.24"/><path d="M10.73 5.08A10.43 10.43 0 0 1 12 5c7 0 10 7 10 7a13.16 13.16 0 0 1-1.67 2.68"/><path d="M6.61 6.61A13.526 13.526 0 0 0 2 12s3 7 10 7a9.74 9.74 0 0 0 5.39-1.61"/><line x1="2" y1="2" x2="22" y2="22"/>
                                        </svg>
                                    </button>
                                </div>
                                <span id="pwMatchHint" class="field-hint">Nhập lại để xác nhận</span>
                            </div>
                        </c:if>

                        <div class="form-field">
                            <label for="sdt">Số điện thoại</label>
                            <input type="text" id="sdt" name="sdt" value="<c:out value='${nhanVien.sdt}'/>" pattern="0[0-9]{9}" maxlength="10" title="SĐT phải đúng 10 số và bắt đầu bằng 0" placeholder="VD: 0912345678">
                            <span class="field-hint">10 số, bắt đầu bằng 0</span>
                        </div>

                        <div class="form-field">
                            <label for="chucVu">Chức vụ</label>
                            <input type="text" id="chucVu" name="chucVu" value="<c:out value='${nhanVien.chucVu}'/>" maxlength="50" placeholder="VD: Lễ tân ca sáng">
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn-primary-ynwa">${laThemMoi ? 'Thêm lễ tân' : 'Lưu thay đổi'}</button>
                        <a href="<%= baseUrl %>" class="btn-outline-ynwa btn-lg">Hủy</a>
                    </div>
                </form>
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
        btn.setAttribute('aria-label', isHidden ? 'Ẩn mật khẩu' : 'Hiện mật khẩu');
        var eye = btn.querySelector('.icon-eye');
        var eyeOff = btn.querySelector('.icon-eye-off');
        if (eye && eyeOff) {
            eye.style.display = isHidden ? 'none' : 'block';
            eyeOff.style.display = isHidden ? 'block' : 'none';
        }
    }

    (function () {
        var form = document.getElementById('nvForm');
        var pw = document.getElementById('matKhau');
        var cpw = document.getElementById('xacNhanMatKhau');
        var hint = document.getElementById('pwMatchHint');
        if (!form || !pw || !cpw || !hint) return;

        function checkMatch() {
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

        pw.addEventListener('input', checkMatch);
        cpw.addEventListener('input', checkMatch);
        form.addEventListener('submit', function (e) {
            if (!checkMatch()) {
                e.preventDefault();
                cpw.reportValidity();
                cpw.focus();
            }
        });
    })();
</script>
</body>
</html>
