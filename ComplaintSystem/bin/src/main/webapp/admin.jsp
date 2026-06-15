<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.complaint.model.User, com.complaint.model.Complaint, com.complaint.dao.ComplaintDAO, com.complaint.dao.UserDAO, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    if (!user.isAdmin()) { response.sendRedirect("dashboard.jsp"); return; }

    // Load stats if not already loaded by servlet
    ComplaintDAO dao = new ComplaintDAO();
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
    if (complaints == null) complaints = dao.getAllComplaints();

    int totalComplaints = request.getAttribute("totalComplaints") != null ? (int)request.getAttribute("totalComplaints") : dao.countByStatus("ALL");
    int pendingCount = request.getAttribute("pendingCount") != null ? (int)request.getAttribute("pendingCount") : dao.countByStatus("PENDING");
    int progressCount = request.getAttribute("progressCount") != null ? (int)request.getAttribute("progressCount") : dao.countByStatus("IN_PROGRESS");
    int resolvedCount = request.getAttribute("resolvedCount") != null ? (int)request.getAttribute("resolvedCount") : dao.countByStatus("RESOLVED");
    int rejectedCount = request.getAttribute("rejectedCount") != null ? (int)request.getAttribute("rejectedCount") : dao.countByStatus("REJECTED");
    int totalUsers = request.getAttribute("totalUsers") != null ? (int)request.getAttribute("totalUsers") : new UserDAO().getTotalUsers();

    request.setAttribute("currentPage", "admin");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Complaint System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="main-container">

    <div class="page-header">
        <h1 class="page-title">Admin Dashboard 🛡️</h1>
        <p class="page-subtitle">Manage and resolve all citizen complaints</p>
    </div>

    <!-- Stats -->
    <div class="stats-grid">
        <div class="stat-card total">
            <div class="stat-icon">📋</div>
            <div>
                <div class="stat-number"><%= totalComplaints %></div>
                <div class="stat-label">Total Complaints</div>
            </div>
        </div>
        <div class="stat-card pending">
            <div class="stat-icon">⏳</div>
            <div>
                <div class="stat-number"><%= pendingCount %></div>
                <div class="stat-label">Pending</div>
            </div>
        </div>
        <div class="stat-card progress">
            <div class="stat-icon">🔄</div>
            <div>
                <div class="stat-number"><%= progressCount %></div>
                <div class="stat-label">In Progress</div>
            </div>
        </div>
        <div class="stat-card resolved">
            <div class="stat-icon">✅</div>
            <div>
                <div class="stat-number"><%= resolvedCount %></div>
                <div class="stat-label">Resolved</div>
            </div>
        </div>
        <div class="stat-card rejected">
            <div class="stat-icon">❌</div>
            <div>
                <div class="stat-number"><%= rejectedCount %></div>
                <div class="stat-label">Rejected</div>
            </div>
        </div>
        <div class="stat-card users">
            <div class="stat-icon">👥</div>
            <div>
                <div class="stat-number"><%= totalUsers %></div>
                <div class="stat-label">Registered Users</div>
            </div>
        </div>
    </div>

    <!-- Filter Buttons -->
    <div class="filter-bar">
        <a href="admin" class="filter-btn active">All (<%= totalComplaints %>)</a>
        <a href="admin?action=filter&status=PENDING" class="filter-btn">⏳ Pending (<%= pendingCount %>)</a>
        <a href="admin?action=filter&status=IN_PROGRESS" class="filter-btn">🔄 In Progress (<%= progressCount %>)</a>
        <a href="admin?action=filter&status=RESOLVED" class="filter-btn">✅ Resolved (<%= resolvedCount %>)</a>
        <a href="admin?action=filter&status=REJECTED" class="filter-btn">❌ Rejected (<%= rejectedCount %>)</a>
    </div>

    <!-- Complaints Table -->
    <div class="card">
        <div class="card-header">
            <span class="card-title">All Complaints</span>
        </div>
        <div class="table-wrapper">
            <% if (complaints == null || complaints.isEmpty()) { %>
                <div class="empty-state">
                    <div class="empty-state-icon">📭</div>
                    <h3>No complaints found</h3>
                    <p>No complaints match the selected filter.</p>
                </div>
            <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Complaint No.</th>
                        <th>User</th>
                        <th>Category</th>
                        <th>Subject</th>
                        <th>Priority</th>
                        <th>Status</th>
                        <th>Date</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% int sr = 1;
                       for (Complaint c : complaints) { %>
                    <tr>
                        <td style="color:#adb5bd;"><%= sr++ %></td>
                        <td><span class="complaint-no"><%= c.getComplaintNo() %></span></td>
                        <td>
                            <div style="font-weight:500;"><%= c.getUserFullName() %></div>
                            <div style="font-size:0.78rem; color:#6c757d;">@<%= c.getUserName() %></div>
                        </td>
                        <td><%= c.getCategory() %></td>
                        <td style="max-width:180px; overflow:hidden; text-overflow:ellipsis; white-space:nowrap;" title="<%= c.getSubject() %>"><%= c.getSubject() %></td>
                        <td><span class="badge <%= c.getPriorityBadgeClass() %>"><%= c.getPriority() %></span></td>
                        <td><span class="badge <%= c.getStatusBadgeClass() %>"><%= c.getStatus().replace("_"," ") %></span></td>
                        <td style="font-size:0.82rem; color:#6c757d;"><%= c.getCreatedAt().toString().substring(0,10) %></td>
                        <td><a href="admin?action=view&id=<%= c.getId() %>" class="btn btn-primary btn-sm">Manage</a></td>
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
