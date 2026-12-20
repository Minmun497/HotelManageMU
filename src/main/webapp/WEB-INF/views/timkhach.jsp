<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Tìm khách</title></head>
<body>
    <h2>Tìm khách</h2>
    <p style="color:red"><c:out value="${loi}"/></p>

    <%-- Form tìm dùng GET vì chỉ đọc dữ liệu --%>
    <form action="${base}" method="get">
        <input type="text" name="tuKhoa" size="30" placeholder="Tên, SĐT hoặc CCCD"
               value="<c:out value='${tuKhoa}'/>">
        <button type="submit">Tìm</button>
    </form>

    <c:if test="${empty daTimKiem && empty loi}">
        <p>Nhập tên, số điện thoại hoặc CCCD của khách để tìm.</p>
    </c:if>

    <c:if test="${daTimKiem}">
        <c:if test="${empty dsKhach}">
            <p>Không tìm thấy khách nào.</p>
        </c:if>
        <c:if test="${not empty dsKhach}">
            <c:if test="${quaGioiHan}">
                <p>Chỉ hiện ${toiDa} khách đầu tiên. Hãy nhập từ khóa cụ thể hơn.</p>
            </c:if>
            <table border="1" cellpadding="6">
                <tr><th>ID</th><th>Họ tên</th><th>SĐT</th><th>CCCD</th><th>Email</th><th></th></tr>
                <c:forEach var="k" items="${dsKhach}">
                    <tr>
                        <td>${k.id}</td>
                        <td><c:out value="${k.hoTen}"/></td>
                        <td><c:out value="${k.sdt}"/></td>
                        <td><c:out value="${k.cccd}"/></td>
                        <td><c:out value="${k.email}"/></td>
                        <td><a href="${lichSuUrl}?khachId=${k.id}">Lịch sử lưu trú</a></td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>
    </c:if>
</body>
</html>
