<%-- 
    Document   : backlink
    Created on : 12 6, 26, 8:27:39 PM
    Author     : LORENZO BARROS
--%>

<%
    String role = (String) session.getAttribute("role");
    String base = request.getContextPath();
    String href = base + "/index.jsp";
    String label = "Back to Login";

    if ("student".equals(role)) {
        href = base + "/student/welcome.jsp";
        label = "Back to Home";
    } else if ("teacher".equals(role)) {
        href = base + "/teacher/welcome.jsp";
        label = "Back to Home";
    }
%>
<a href="<%= href %>"><%= label %></a>