<%-- 
    Document   : courses
    Created on : Dec 7, 2026, 2:32:18 AM
    Author     : Gabriel
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-Control", "no-store");

    String role = (String) session.getAttribute("role");
    if ("teacher".equals(role)) {
        response.sendError(403);
        return;
    } else if (!"student".equals(role)) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>Courses</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    </head>
    <body>
        <jsp:include page="/WEB-INF/header.jsp">
            <jsp:param name="title" value="COURSES"/>
        </jsp:include>
        <main>
            <div class="card">
                <h2>My Courses</h2>
                <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Code</th>
                            <th>Course Title</th>
                            <th>Units</th>
                            <th>Grade</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>ICS2608</td>
                            <td>Web Application Development</td>
                            <td>3</td>
                            <td><%= application.getAttribute("grade.ICS2608") %></td>
                        </tr>
                        <tr>
                            <td>MATH101</td>
                            <td>Calculus 1</td>
                            <td>3</td>
                            <td><%= application.getAttribute("grade.MATH101") %></td>
                        </tr>
                        <tr>
                            <td>PHYS101</td>
                            <td>Physics 1</td>
                            <td>4</td>
                            <td><%= application.getAttribute("grade.PHYS101") %></td>
                        </tr>
                        <tr>
                            <td>ENG101</td>
                            <td>Purposive Communication</td>
                            <td>3</td>
                            <td><%= application.getAttribute("grade.ENG101") %></td>
                        </tr>
                    </tbody>
                </table>
                </div>
            </div>
        </main>
        <%@ include file="/WEB-INF/footer.jsp" %>
    </body>
</html>
