<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>403 - Forbidden</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <!-- header-->
    <%@ include file="/WEB-INF/header.jsp" %>
    
    <main>
    <div class="container">
    <h2>403 - Forbidden</h2>
    
    <hr>
    
    <p>You do not have permission to access this page.</p>
    <a href="${pageContext.request.contextPath}/index.jsp">Back to login</a>
    </div>
    </main>
    
    <!-- footer-->
    <%@ include file="/WEB-INF/footer.jsp" %>
</body>
</html>
