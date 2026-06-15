<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.complaint.model.User, com.complaint.dao.ComplaintDAO, com.complaint.model.Complaint, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    if (user.isAdmin()) { response.sendRedirect("admin.jsp"); return; }

    ComplaintDAO dao = new ComplaintDAO();
    List<Complaint> complaints = dao.getComplaintsByUser(user.getId());
    int total = complaints.size();
    long pending = complaints.stream().filter(c -> "PENDING".equals(c.getStatus())).count();
    long inProgress = complaints.stream().filter(c -> "IN_PROGRESS".equals(c.getStatus())).count();
    long resolved = complaints.stream().filter(c -> "RESOLVED".equals(c.getStatus())).count();

    String success = (String) request.getAttribute("success");
    String error = (String) request.getAttribute("error");
    request.setAttribute("currentPage", "dashboard");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Complaint System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="main-container">

    <div class="page-header">
        <h1 class="page-title">Welcome, <%= user.getFullName() %> 👋</h1>
        <p class="page-subtitle">Here's an overview of your complaints</p>
    </div>

    <% if (success != null) { %>
        <div class="alert alert-success">✅ <%= success %></div>
    <% } %>
    <% if (error != null) { %>
        <div class="alert alert-error">⚠️ <%= error %></div>
    <% } %>

    <!-- Stats -->
    <div class="stats-grid">
        <div class="stat-card total">
            <div class="stat-icon">📋</div>
            <div>
                <div class="stat-number"><%= total %></div>
                <div class="stat-label">Total Complaints</div>
            </div>
        </div>
        <div class="stat-card pending">
            <div class="stat-icon">⏳</div>
            <div>
                <div class="stat-number"><%= pending %></div>
                <div class="stat-label">Pending</div>
            </div>
        </div>
        <div class="stat-card progress">
            <div class="stat-icon">🔄</div>
            <div>
                <div class="stat-number"><%= inProgress %></div>
                <div class="stat-label">In Progress</div>
            </div>
        </div>
        <div class="stat-card resolved">
            <div class="stat-icon">✅</div>
            <div>
                <div class="stat-number"><%= resolved %></div>
                <div class="stat-label">Resolved</div>
            </div>
        </div>
    </div>

    <!-- Quick Action -->
    <div style="margin-bottom:1.5rem;">
        <a href="submit-complaint.jsp" class="btn btn-accent">➕ Submit New Complaint</a>
    </div>

    <!-- Recent Complaints -->
    <div class="card">
        <div class="card-header">
            <span class="card-title">Recent Complaints</span>
            <a href="complaint?action=list" class="btn btn-outline btn-sm">View All</a>
        </div>
        <div class="table-wrapper">
            <% if (complaints.isEmpty()) { %>
                <div class="empty-state">
                    <div class="empty-state-icon">📭</div>
                    <h3>No complaints yet</h3>
                    <p>You haven't submitted any complaints. <a href="submit-complaint.jsp">Submit your first one!</a></p>
                </div>
            <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th>Complaint No.</th>
                        <th>Category</th>
                        <th>Subject</th>
                        <th>Priority</th>
                        <th>Status</th>
                        <th>Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (int i = 0; i < Math.min(complaints.size(), 5); i++) {
                        Complaint c = complaints.get(i); %>
                    <tr>
                        <td><span class="complaint-no"><%= c.getComplaintNo() %></span></td>
                        <td><%= c.getCategory() %></td>
                        <td style="max-width:200px; overflow:hidden; text-overflow:ellipsis; white-space:nowrap;"><%= c.getSubject() %></td>
                        <td><span class="badge <%= c.getPriorityBadgeClass() %>"><%= c.getPriority() %></span></td>
                        <td><span class="badge <%= c.getStatusBadgeClass() %>"><%= c.getStatus().replace("_", " ") %></span></td>
                        <td style="font-size:0.82rem; color:#6c757d;"><%= c.getCreatedAt().toString().substring(0,10) %></td>
                        <td><a href="complaint?action=view&id=<%= c.getId() %>" class="btn btn-outline btn-sm">View</a></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% } %>
        </div>
    </div>
</div>
</body>
</html>
