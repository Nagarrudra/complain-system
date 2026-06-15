<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.complaint.model.User, com.complaint.model.Complaint, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    List<Complaint> complaints = (List<Complaint>) request.getAttribute("complaints");
    request.setAttribute("currentPage", "mycomplaints");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Complaints</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="main-container">
    <div class="page-header">
        <h1 class="page-title">My Complaints</h1>
        <p class="page-subtitle">All complaints submitted by you</p>
    </div>

    <div style="margin-bottom:1.5rem;">
        <a href="submit-complaint.jsp" class="btn btn-accent">➕ New Complaint</a>
    </div>

    <div class="card">
        <div class="card-header">
            <span class="card-title">Complaint History (<%= complaints != null ? complaints.size() : 0 %>)</span>
        </div>
        <div class="table-wrapper">
            <% if (complaints == null || complaints.isEmpty()) { %>
                <div class="empty-state">
                    <div class="empty-state-icon">📭</div>
                    <h3>No complaints found</h3>
                    <p><a href="submit-complaint.jsp">Submit your first complaint</a></p>
                </div>
            <% } else { %>
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Complaint No.</th>
                        <th>Category</th>
                        <th>Subject</th>
                        <th>Priority</th>
                        <th>Status</th>
                        <th>Submitted</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% int sr = 1;
                       for (Complaint c : complaints) { %>
                    <tr>
                        <td style="color:#adb5bd;"><%= sr++ %></td>
                        <td><span class="complaint-no"><%= c.getComplaintNo() %></span></td>
                        <td><%= c.getCategory() %></td>
                        <td style="max-width:220px; overflow:hidden; text-overflow:ellipsis; white-space:nowrap;" title="<%= c.getSubject() %>"><%= c.getSubject() %></td>
                        <td><span class="badge <%= c.getPriorityBadgeClass() %>"><%= c.getPriority() %></span></td>
                        <td><span class="badge <%= c.getStatusBadgeClass() %>"><%= c.getStatus().replace("_"," ") %></span></td>
                        <td style="font-size:0.82rem; color:#6c757d;"><%= c.getCreatedAt().toString().substring(0,10) %></td>
                        <td><a href="complaint?action=view&id=<%= c.getId() %>" class="btn btn-outline btn-sm">👁 View</a></td>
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
