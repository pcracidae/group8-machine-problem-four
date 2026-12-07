<%-- 
    Document   : welcome
    Created on : Dec 7, 2026, 4:18:18 AM
    Author     : Gabriel
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-store");

    String role = (String) session.getAttribute("role");
    if ("student".equals(role)) {
        response.sendError(403);
        return;
    } else if (!"teacher".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Welcome Teacher</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    </head>
    <body>
        <jsp:include page="/WEB-INF/header.jsp">
            <jsp:param name="title" value="HOME"/>
        </jsp:include>
        <main>
            <div class="card">
                <h1>Welcome Teacher ${sessionScope.displayName}!</h1>
                <div class="tiles">
                    <a class="tile tile-red" href="classes.jsp">View Assigned Classes</a>
                </div>
            </div>
        </main>
        <%@ include file="/WEB-INF/footer.jsp" %>
    </body>
</html>