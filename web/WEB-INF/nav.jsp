<%-- 
    Document   : nav
    Created on : 12 6, 26, 6:11:14 PM
    Author     : LORENZO BARROS
--%>

<%
    String role = (String) session.getAttribute("role");
    String base = request.getContextPath();
%>
<nav class="menu">
    <% if ("student".equals(role)) { %>
        <a href="<%= base %>/student/welcome.jsp">Home</a>
        <a href="<%= base %>/student/courses.jsp">Courses</a>
        <a href="<%= base %>/student/grades.jsp">Grades</a>
    <% } else { %>
        <a href="<%= base %>/teacher/welcome.jsp">Home</a>
        <a href="<%= base %>/teacher/classes.jsp">Classes</a>
    <% } %>
    <form action="<%= base %>/LogoutServlet" method="post">
        <button type="submit">Logout</button>
    </form>
</nav>
