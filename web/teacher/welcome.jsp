<!-- teacher welcome.jsp-->
<html>
    <head>
         <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Welcome Teacher</title>
        <% 
            String role = (session!=null)? (String) session.getAttribute("role") : null;
            if("teacher".equals(role)){
               
            }
            else if("student".equals(role)){
                response.sendRedirect(request.getContextPath() + "/student/welcome.jsp");
                return;
            }else{
                response.sendRedirect(request.getContextPath() + "/index.jsp");
            }
        %>
    </head>
    <body>
        <%@ include file="/WEB-INF/header.jsp" %>
        <form action="<%= request.getContextPath() %>/LogoutServlet" method="post">
            <button type="submit">Logout</button>
        </form>
        <main>
            <div> 
                <h1>Welcome Teacher <% session.getAttribute("username"); %></h1>
            </div>
        </main>
        <%@ include file="/WEB-INF/footer.jsp" %>    
    </body>
</html>