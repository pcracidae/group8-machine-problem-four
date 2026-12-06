<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>500 - Internal Server Error</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
    <jsp:include page="/WEB-INF/header.jsp">
        <jsp:param name="title" value="ERROR 500"/>
    </jsp:include>

    <main>
        <div class="container">
            <h2>500 - Internal Server Error</h2>
            <hr>
            <p>Something went wrong on the server.</p>
            <jsp:include page="/WEB-INF/backlink.jsp"/>
        </div>
    </main>

    <%@ include file="/WEB-INF/footer.jsp" %>
</body>
</html>