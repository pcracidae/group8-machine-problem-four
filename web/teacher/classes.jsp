<%-- 
    Document   : classes
    Created on : Dec 7, 2026, 4:21:18 AM
    Author     : Gabriel
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-store");

    String role = (String) session.getAttribute("role");
    if ("student".equals(role)) {
        response.sendError(403);
        return;
    } else if (!"teacher".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Classes</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    </head>
    <body>
        <jsp:include page="/WEB-INF/header.jsp">
            <jsp:param name="title" value="CLASSES"/>
        </jsp:include>
        <main>
            <div class="card">
                <h2>Student Grades</h2>
                <% if (request.getParameter("saved") != null) { %>
                <p>Grades saved.</p>
                <% } %>
                <form action="${pageContext.request.contextPath}/UpdateGradesServlet" method="post">
                    <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Code</th>
                                <th>Course Title</th>
                                <th>Grade</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>ICS2608</td>
                                <td>Web Application Development</td>
                                <td>
                                    <input 
                                        type="text" 
                                        name="grade.ICS2608" 
                                        value="<%= application.getAttribute("grade.ICS2608") %>"
                                        >
                                </td>
                            </tr>
                            <tr>
                                <td>MATH101</td>
                                <td>Calculus 1</td>
                                <td>
                                    <input 
                                        type="text" 
                                        name="grade.MATH101" 
                                        value="<%= application.getAttribute("grade.MATH101") %>"
                                        >
                                </td>
                            </tr>
                            <tr>
                                <td>PHYS101</td>
                                <td>Physics 1</td>
                                <td>
                                    <input 
                                        type="text" 
                                        name="grade.PHYS101" 
                                        value="<%= application.getAttribute("grade.PHYS101") %>"
                                        >
                                </td>
                            </tr>
                            <tr>
                                <td>ENG101</td>
                                <td>Purposive Communication</td>
                                <td><input 
                                        type="text" 
                                        name="grade.ENG101" 
                                        value="<%= application.getAttribute("grade.ENG101") %>"
                                        >
                                </td>
                            </tr>
                        </tbody>
                    </table>
                    </div>
                    <button class="btn submit" type="submit">Save Grades</button>
                </form>
            </div>
        </main>
        <%@ include file="/WEB-INF/footer.jsp" %>
    </body>
</html>
