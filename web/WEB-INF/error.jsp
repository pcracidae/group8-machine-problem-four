<%-- 
    Document   : error
    Created on : 10 25, 26, 1:10:53 PM
    Author     : LORENZO BARROS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login Error</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <jsp:include page="/WEB-INF/header.jsp">
        <jsp:param name="title" value="LOGIN ERROR"/>
    </jsp:include>

    <main>
        <div class="container">
            <h2>Login Failed</h2>
            <hr>
            <p>${errorMessage}</p>
            <a href="${pageContext.request.contextPath}/index.jsp">Try again</a>
        </div>
    </main>

    <%@ include file="/WEB-INF/footer.jsp" %>
</body>
</html>
