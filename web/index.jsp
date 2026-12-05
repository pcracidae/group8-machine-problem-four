<%-- 
    Document   : index
    Created on : Nov 23, 2026, 7:49:27 AM
    Author     : Gabriel
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%  
    String role = (session!=null)? (String) session.getAttribute("role") : null;
    if("student".equals(role)){
        response.sendRedirect(request.getContextPath() + "/student/welcome.jsp");
        return;
    }
    else if("teacher".equals(role)){
        response.sendRedirect(request.getContextPath() + "/teacher/welcome.jsp");
        return;
    }
    
%>
<!DOCTYPE html>
<html>
<<<<<<< Updated upstream
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
     <!-- header-->
    <%@ include file="/WEB-INF/header.jsp" %>
    
    <main>
    <form action="LoginServlet" method="post">
        <div class="container">
            <h2>Login</h2>
            
            <hr>
            
            <input type="text" name="username" placeholder="Username">
            <input type="password" name="password" placeholder="Password">
            <button class="btn login" type="submit">Login</button>
        </div>
    </form>
    </main>
    
    <!-- footer-->
    <%@ include file="/WEB-INF/footer.jsp" %>
</body>
=======
    <head>
         <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Login</title>
    </head>
    <body>
        <%@ include file="/WEB-INF/header.jsp" %>
        <main>
            <div> <!-- the dark LOG IN header in Login Var. 2 from the mp4 css draft-->
                <h2>LOG IN</h2>
                <!--VISITOR COUNT STUFF HERE -->
                <p>Visitor Count:</p>
                <span><!--visitor count value--></span>
            </div>
            <form action="LoginServlet" method="post">
                <div class="container">
               

                    <input type="text" name="username" placeholder="Username">
                    <input type="password" name="password" placeholder="Password">
                    <button class="btn login" type="submit">Login</button>
                </div>
            </form>
        </main>
        <%@ include file="/WEB-INF/footer.jsp" %>
    </body>
>>>>>>> Stashed changes
</html>
