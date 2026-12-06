<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>405 - Method Not Allowed</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <!-- header-->
    <%@ include file="/WEB-INF/header.jsp" %>
    
    <main>
    <div class="container">
    <h2>405 - Method Not Allowed</h2>
    
    <hr>
    
    <p>This page cannot be accessed this way.</p>
    <a href="${pageContext.request.contextPath}/index.jsp">Back to login</a>
    </div>
    </main>
    
    <!-- footer-->
    <%@ include file="/WEB-INF/footer.jsp" %>
</body>
</html>
