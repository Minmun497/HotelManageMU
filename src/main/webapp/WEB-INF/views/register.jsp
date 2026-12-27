<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    request.setAttribute("initialMode", "register");
%>
<jsp:forward page="login.jsp" />
