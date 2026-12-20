<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sơ đồ phòng</title>
    <style>
        .nhom { margin-bottom: 20px; }
        .luoi { display: flex; flex-wrap: wrap; gap: 10px; }
        .o { width: 130px; padding: 10px; border: 1px solid #888; border-radius: 6px; text-align: center; }
        .o b { font-size: 1.2em; }
        .trangthai-trong { background: #c8f7c5; }
        .trangthai-dango { background: #f7c5c5; }
        .trangthai-dondep { background: #fdf2b3; }
        .trangthai-baotri { background: #d0d0d0; }
        .trangthai-khac { background: #ffffff; }
        .chuthich span { display: inline-block; padding: 3px 10px; margin-right: 6px; border: 1px solid #888; border-radius: 4px; }
    </style>
</head>
<body>
    <h2>Sơ đồ phòng</h2>

    <p class="chuthich">
        <span class="trangthai-trong">Trống</span>
        <span class="trangthai-dango">Đang ở / đang dùng</span>
        <span class="trangthai-dondep">Đang dọn dẹp</span>
        <span class="trangthai-baotri">Bảo trì</span>
    </p>

    <c:if test="${empty dsNhom}">
        <p>Chưa có phòng nào.</p>
    </c:if>

    <c:forEach var="nhom" items="${dsNhom}">
        <div class="nhom">
            <h3><c:out value="${nhom.ten}"/> (${nhom.soPhong} phòng)</h3>
            <div class="luoi">
                <c:forEach var="p" items="${nhom.dsPhong}">
                    <div class="o ${p.lopCss}">
                        <b><c:out value="${p.soPhong}"/></b><br>
                        <c:out value="${p.tenLoai}"/><br>
                        ${p.trangThaiHienThi}
                    </div>
                </c:forEach>
            </div>
        </div>
    </c:forEach>
</body>
</html>
