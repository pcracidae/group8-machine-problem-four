<%-- 
    Document   : index
    Created on : Nov 23, 2026, 7:49:27 AM
    Author     : Gabriel
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-store");
    
    String role = (String) session.getAttribute("role");
    if ("student".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/student/welcome.jsp");
        return;
    } else if ("teacher".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/teacher/welcome.jsp");
        return;
    }

    synchronized (application) {
        if (session.getAttribute("counted") == null) {
            Integer count = (Integer) application.getAttribute("visitorCount");
            if (count == null) {
                count = 0;
            }
            application.setAttribute("visitorCount", count + 1);
            session.setAttribute("counted", Boolean.TRUE);
        }
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Login</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    </head>
    <script>
        window.addEventListener("pageshow", function (e) 
        { 
            if (e.persisted) location.reload(); 
        });
    </script>
    <body class="login-page">
        <jsp:include page="/WEB-INF/header.jsp">
            <jsp:param name="title" value="LOG IN"/>
        </jsp:include>
        <main>
            <form action="LoginServlet" method="post">
                <div class="container">
                    <h2>LOG IN TO CICSGRADES</h2>
                    <input type="text" name="username" placeholder="Username">
                    <input type="password" name="password" placeholder="Password">
                    <button class="btn login arrow-btn" type="submit"><span>Login</span></button>
                </div>
            </form>
        </main>
        <%@ include file="/WEB-INF/footer.jsp" %>
    </body>
</html>