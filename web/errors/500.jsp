<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>500 - Internal Server Error</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <!-- header-->
    <%@ include file="/WEB-INF/header.jsp" %>
    
    <main>
    <div class="container">
    <h2>500 - Internal Server Error</h2>
    
    <hr>
    
    <p>Something went wrong on the server.</p>
    <a href="${pageContext.request.contextPath}/index.jsp">Back to login</a>
    </div>
    </main>
    
    <!-- footer-->
    <%@ include file="/WEB-INF/footer.jsp" %>
</body>
</html>
