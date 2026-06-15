<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.complaint.model.User" %>
<%
    User navUser = (User) session.getAttribute("user");
    String currentPage = (String) request.getAttribute("currentPage");
    if (currentPage == null) currentPage = "";
%>
<nav class="navbar">
    <a href="<%= navUser != null && navUser.isAdmin() ? "admin.jsp" : "dashboard.jsp" %>" class="navbar-brand">
        <div class="brand-icon">📋</div>
        <span class="brand-text">ComplaintMS</span>
    </a>
    <ul class="navbar-nav">
        <% if (navUser != null) { %>
            <% if (!navUser.isAdmin()) { %>
                <li><a href="dashboard.jsp" class="nav-link <%= "dashboard".equals(currentPage) ? "active" : "" %>">🏠 Dashboard</a></li>
                <li><a href="submit-complaint.jsp" class="nav-link <%= "submit".equals(currentPage) ? "active" : "" %>">➕ New Complaint</a></li>
                <li><a href="complaint?action=list" class="nav-link <%= "mycomplaints".equals(currentPage) ? "active" : "" %>">📂 My Complaints</a></li>
            <% } else { %>
                <li><a href="admin.jsp" class="nav-link <%= "admin".equals(currentPage) ? "active" : "" %>">📊 Dashboard</a></li>
                <li><a href="admin?action=list" class="nav-link <%= "allcomplaints".equals(currentPage) ? "active" : "" %>">📋 All Complaints</a></li>
            <% } %>
            <li><a href="#" class="nav-link" style="cursor:default; opacity:0.8;">👤 <%= navUser.getFullName() %></a></li>
            <li><a href="logout" class="nav-link logout">🚪 Logout</a></li>
        <% } %>
    </ul>
</nav>
