<%-- 
    Document   : header
    Created on : 10 25, 26, 10:43:38 PM
    Author     : LORENZO BARROS
--%>

<%
    String role = (String) session.getAttribute("role");
    boolean loggedIn = (role != null);
%>
<header class="topbar">
    <% if (loggedIn) { %>
    <input type="checkbox" id="menu-toggle" class="menu-toggle">
    <% } %>

    <div class="bar-left">
        <% if (loggedIn) { %>
        <label for="menu-toggle" class="hamburger" aria-label="Menu">
            <span></span><span></span><span></span>
        </label>
        <% } %>
        <strong class="page-title">${param.title}</strong>
    </div>

    <span class="team">${pageheader}</span>
    <span class="user">
        <% if (loggedIn) { %>
        ${sessionScope.displayName}
        <% } else if ("LOG IN".equals(request.getParameter("title"))) { %>
        Visitors: ${applicationScope.visitorCount}
        <% } %>
    </span>

    <% if (loggedIn) { %>
    <jsp:include page="/WEB-INF/nav.jsp"/>
    <% }%>
</header>
