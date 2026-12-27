<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String baseUrl = ctx + "/quanly/nhanvien";
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "Q";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý nhân viên - YOU'LL NEVER WALK ALONE HOTEL</title>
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

        /* Thông báo */
        .alert-loi {
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 16px;
            font-size: 13.5px;
            font-weight: 500;
        }
        .alert-ok {
            background: #F0FDF4;
            color: #166534;
            border: 1px solid #BBF7D0;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 16px;
            font-size: 13.5px;
            font-weight: 600;
        }

        /* Nút */
        .btn-primary-ynwa {
            height: 38px;
            padding: 0 18px;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13.5px;
            font-weight: 700;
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
            transition: var(--transition);
        }
        .btn-primary-ynwa:hover {
            background: var(--espresso-800);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }
        .btn-outline-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: 1.5px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            text-decoration: none;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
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
            height: 38px;
            padding: 0 16px;
            border-radius: 10px;
            font-size: 13.5px;
        }
        .btn-dark-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: none;
            background: var(--espresso-800);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-dark-ynwa:hover {
            background: var(--espresso-900);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(26, 19, 14, 0.2);
        }
        .btn-danger-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: 1.5px solid #F2B8B5;
            background: #FFF6F6;
            color: #B42318;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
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
        .btn-danger-ynwa:hover {
            background: #FEE4E2;
            border-color: #E28681;
            color: #912018;
            transform: none;
            box-shadow: none;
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

        .staff-code {
            font-family: var(--font-2);
            font-weight: 800;
            color: var(--espresso-900);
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
        .st-active { background: #DCFCE7; color: #166534; }
        .st-locked { background: #FEE2E2; color: #991B1B; }
        .st-role { background: var(--sand-100); color: var(--espresso-800); }

        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
        }

        /* Modal Đặt lại mật khẩu */
        .modal-backdrop {
            display: none;
            position: fixed;
            inset: 0;
            z-index: 1000;
            background: rgba(26, 19, 14, 0.52);
            backdrop-filter: blur(2px);
            align-items: center;
            justify-content: center;
            padding: 16px;
        }
        .modal-backdrop.is-open {
            display: flex;
        }
        .modal-box {
            width: 100%;
            max-width: 440px;
            background: #FFFFFF;
            border: 1px solid var(--border-hairline);
            border-radius: 16px;
            box-shadow: 0 20px 50px rgba(26, 19, 14, 0.25);
            overflow: hidden;
            animation: modalPop 0.16s ease-out;
        }
        @keyframes modalPop {
            from { opacity: 0; transform: translateY(8px) scale(0.98); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
        .modal-head {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            padding: 18px 20px 14px;
            border-bottom: 1px solid var(--border-hairline);
            background: var(--sand-50);
        }
        .modal-head-left {
            display: flex;
            align-items: center;
            gap: 10px;
            min-width: 0;
        }
        .modal-head h4 {
            margin: 0;
            font-family: var(--font-2);
            font-size: 16px;
            font-weight: 700;
            color: var(--espresso-900);
        }
        .modal-sub {
            font-size: 12.5px;
            color: var(--text-muted);
            margin-top: 2px;
        }
        .modal-close {
            width: 32px;
            height: 32px;
            padding: 0;
            border: none;
            border-radius: 8px;
            background: transparent;
            color: var(--text-muted);
            font-size: 20px;
            line-height: 1;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: none;
            text-transform: none;
            flex-shrink: 0;
            transition: var(--transition);
        }
        .modal-close:hover {
            background: var(--sand-100);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }
        .modal-body {
            padding: 20px;
            display: flex;
            flex-direction: column;
            gap: 16px;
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
        .form-field input {
            width: 100%;
            height: 43px;
            padding: 0 44px 0 14px;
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
        .field-hint {
            font-size: 11.8px;
            color: var(--text-muted);
        }
        .field-hint.is-err { color: #B42318; font-weight: 600; }
        .field-hint.is-ok { color: #166534; font-weight: 600; }

        .pw-wrap {
            position: relative;
            display: flex;
            align-items: center;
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
        .modal-foot {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            padding: 14px 20px 18px;
            border-top: 1px solid var(--border-hairline);
            background: #FCFAF7;
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Quản lý nhân viên</h2>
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

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>
                <c:if test="${param.ok == 'mk'}">
                    <div class="alert-ok">Đã đặt lại mật khẩu thành công!</div>
                </c:if>

                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                                <circle cx="12" cy="10" r="3"/>
                            </svg>
                        </div>
                        <h3>Danh sách nhân viên</h3>
                        <c:if test="${not empty dsNhanVien}">
                            <span class="count-chip">${dsNhanVien.size()} nhân viên</span>
                        </c:if>
                    </div>
                    <a href="<%= baseUrl %>?action=them" class="btn-primary-ynwa">+ Thêm lễ tân</a>
                </div>

                <div class="table-wrap">
                    <table class="ynwa-table">
                        <thead>
                            <tr>
                                <th>Mã</th>
                                <th>Họ tên</th>
                                <th>SĐT</th>
                                <th>Chức vụ</th>
                                <th>Tài khoản</th>
                                <th>Trạng thái</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsNhanVien}">
                                    <tr>
                                        <td colspan="7" class="empty" style="text-align: center; padding: 34px; color: var(--text-muted);">
                                            Chưa có dữ liệu
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="nv" items="${dsNhanVien}">
                                        <tr>
                                            <td><span class="staff-code">#NV<c:out value="${nv.id}"/></span></td>
                                            <td><strong><c:out value="${nv.hoTen}"/></strong></td>
                                            <td style="white-space: nowrap; color: var(--text-muted);"><c:out value="${not empty nv.sdt ? nv.sdt : '-'}"/></td>
                                            <td>
                                                <span class="status-pill st-role">
                                                    <c:out value="${not empty nv.chucVu ? nv.chucVu : (nv.vaiTro == 'QUAN_LY' ? 'Quản lý' : 'Lễ tân')}"/>
                                                </span>
                                            </td>
                                            <td><c:out value="${not empty nv.tenDangNhap ? nv.tenDangNhap : '-'}"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${nv.trangThai == 'KHOA'}">
                                                        <span class="status-pill st-locked">Đã khóa</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-pill st-active">Hoạt động</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <a href="<%= baseUrl %>?action=sua&id=<c:out value='${nv.id}'/>" class="btn-outline-ynwa">Sửa</a>

                                                    <c:if test="${nv.taiKhoanId > 0 and nv.taiKhoanId != sessionScope.user.id}">
                                                        <form method="post" action="<%= baseUrl %>" style="display:inline;"
                                                              data-hanh-dong="${nv.trangThai == 'KHOA' ? 'mở khóa' : 'khóa'}"
                                                              data-ten="<c:out value='${nv.hoTen}'/>"
                                                              onsubmit="return confirm('Xác nhận ' + this.dataset.hanhDong + ' tài khoản của ' + this.dataset.ten + '?');">
                                                            <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                                                            <input type="hidden" name="action" value="doitrangthai">
                                                            <input type="hidden" name="id" value="<c:out value='${nv.id}'/>">
                                                            <input type="hidden" name="trangThai" value="${nv.trangThai == 'KHOA' ? 'HOAT_DONG' : 'KHOA'}">
                                                            <button type="submit" class="${nv.trangThai == 'KHOA' ? 'btn-outline-ynwa' : 'btn-danger-ynwa'}">
                                                                ${nv.trangThai == 'KHOA' ? 'Mở khóa' : 'Khóa'}
                                                            </button>
                                                        </form>
                                                    </c:if>

                                                    <c:if test="${nv.vaiTro == 'LE_TAN'}">
                                                        <button type="button" class="btn-dark-ynwa"
                                                                data-id="<c:out value='${nv.id}'/>"
                                                                data-ten="<c:out value='${nv.hoTen}'/>"
                                                                data-user="<c:out value='${nv.tenDangNhap}'/>"
                                                                onclick="openResetModal(this)">
                                                            Đặt lại MK
                                                        </button>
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

<!-- MODAL ĐẶT LẠI MẬT KHẨU -->
<div id="resetPwModal" class="modal-backdrop" role="dialog" aria-modal="true" aria-labelledby="resetModalTitle">
    <div class="modal-box">
        <div class="modal-head">
            <div class="modal-head-left">
                <div class="head-icon">
                    <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                    </svg>
                </div>
                <div>
                    <h4 id="resetModalTitle">Đặt lại mật khẩu</h4>
                    <div class="modal-sub">
                        <span id="resetStaffName"></span> (<strong id="resetStaffUser"></strong>)
                    </div>
                </div>
            </div>
            <button type="button" class="modal-close" onclick="closeResetModal()" aria-label="Đóng">&times;</button>
        </div>

        <form id="resetPwForm" method="post" action="<%= baseUrl %>">
            <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
            <input type="hidden" name="action" value="datlaimatkhau">
            <input type="hidden" id="resetStaffId" name="id" value="">

            <div class="modal-body">
                <div class="form-field">
                    <label for="matKhauMoi">Mật khẩu mới *</label>
                    <div class="pw-wrap">
                        <input type="password" id="matKhauMoi" name="matKhauMoi" minlength="6" maxlength="72" placeholder="Tối thiểu 6 ký tự" autocomplete="new-password" required>
                        <button type="button" class="pw-toggle" onclick="togglePw('matKhauMoi', this)" aria-label="Hiện mật khẩu">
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
                    <label for="xacNhanMatKhauMoi">Nhập lại mật khẩu mới *</label>
                    <div class="pw-wrap">
                        <input type="password" id="xacNhanMatKhauMoi" name="xacNhanMatKhauMoi" minlength="6" maxlength="72" placeholder="Nhập lại đúng mật khẩu mới" autocomplete="new-password" required>
                        <button type="button" class="pw-toggle" onclick="togglePw('xacNhanMatKhauMoi', this)" aria-label="Hiện mật khẩu nhập lại">
                            <svg class="icon-eye" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7z"/><circle cx="12" cy="12" r="3"/>
                            </svg>
                            <svg class="icon-eye-off" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="display:none;">
                                <path d="M9.88 9.88a3 3 0 1 0 4.24 4.24"/><path d="M10.73 5.08A10.43 10.43 0 0 1 12 5c7 0 10 7 10 7a13.16 13.16 0 0 1-1.67 2.68"/><path d="M6.61 6.61A13.526 13.526 0 0 0 2 12s3 7 10 7a9.74 9.74 0 0 0 5.39-1.61"/><line x1="2" y1="2" x2="22" y2="22"/>
                            </svg>
                        </button>
                    </div>
                    <span id="resetMatchHint" class="field-hint">Nhập lại để xác nhận</span>
                </div>
            </div>

            <div class="modal-foot">
                <button type="button" class="btn-outline-ynwa btn-lg" onclick="closeResetModal()">Hủy</button>
                <button type="submit" class="btn-primary-ynwa">Cập nhật mật khẩu</button>
            </div>
        </form>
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

    function resetPwVisibility(id) {
        var inp = document.getElementById(id);
        if (!inp) return;
        inp.type = 'password';
        var wrap = inp.parentElement;
        if (!wrap) return;
        var btn = wrap.querySelector('.pw-toggle');
        if (btn) {
            btn.style.color = 'var(--text-muted)';
            btn.setAttribute('aria-label', 'Hiện mật khẩu');
            var eye = btn.querySelector('.icon-eye');
            var eyeOff = btn.querySelector('.icon-eye-off');
            if (eye && eyeOff) {
                eye.style.display = 'block';
                eyeOff.style.display = 'none';
            }
        }
    }

    function openResetModal(btn) {
        var modal = document.getElementById('resetPwModal');
        var idInp = document.getElementById('resetStaffId');
        var nameEl = document.getElementById('resetStaffName');
        var userEl = document.getElementById('resetStaffUser');
        var pw = document.getElementById('matKhauMoi');
        var cpw = document.getElementById('xacNhanMatKhauMoi');
        var hint = document.getElementById('resetMatchHint');

        idInp.value = btn.dataset.id || '';
        nameEl.textContent = btn.dataset.ten || '';
        userEl.textContent = btn.dataset.user || '';

        pw.value = '';
        cpw.value = '';
        cpw.classList.remove('is-invalid', 'is-valid');
        cpw.setCustomValidity('');
        hint.className = 'field-hint';
        hint.textContent = 'Nhập lại để xác nhận';
        resetPwVisibility('matKhauMoi');
        resetPwVisibility('xacNhanMatKhauMoi');

        modal.classList.add('is-open');
        setTimeout(function () { pw.focus(); }, 60);
    }

    function closeResetModal() {
        var modal = document.getElementById('resetPwModal');
        if (!modal) return;
        modal.classList.remove('is-open');
        resetPwVisibility('matKhauMoi');
        resetPwVisibility('xacNhanMatKhauMoi');
    }

    (function () {
        var modal = document.getElementById('resetPwModal');
        var form = document.getElementById('resetPwForm');
        var pw = document.getElementById('matKhauMoi');
        var cpw = document.getElementById('xacNhanMatKhauMoi');
        var hint = document.getElementById('resetMatchHint');
        if (!modal || !form || !pw || !cpw || !hint) return;

        modal.addEventListener('click', function (e) {
            if (e.target === modal) closeResetModal();
        });
        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape' && modal.classList.contains('is-open')) closeResetModal();
        });

        function checkResetMatch() {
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

        pw.addEventListener('input', checkResetMatch);
        cpw.addEventListener('input', checkResetMatch);
        form.addEventListener('submit', function (e) {
            if (!checkResetMatch()) {
                e.preventDefault();
                cpw.reportValidity();
                cpw.focus();
            }
        });
    })();
</script>
</body>
</html>
