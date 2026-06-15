<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.complaint.model.User, com.complaint.model.Complaint" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    if (!user.isAdmin()) { response.sendRedirect("dashboard.jsp"); return; }
    Complaint c = (Complaint) request.getAttribute("complaint");
    if (c == null) { response.sendRedirect("admin.jsp"); return; }
    String success = (String) request.getAttribute("success");
    String error = (String) request.getAttribute("error");
    request.setAttribute("currentPage", "allcomplaints");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Complaint - <%= c.getComplaintNo() %></title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="main-container">
    <div class="page-header">
        <h1 class="page-title">Manage Complaint</h1>
        <p class="page-subtitle">
            <span class="complaint-no"><%= c.getComplaintNo() %></span> &nbsp;|&nbsp;
            <span class="badge <%= c.getStatusBadgeClass() %>"><%= c.getStatus().replace("_"," ") %></span>
            &nbsp;|&nbsp; Priority: <span class="badge <%= c.getPriorityBadgeClass() %>"><%= c.getPriority() %></span>
        </p>
    </div>

    <div style="margin-bottom:1.5rem;">
        <a href="admin.jsp" class="btn btn-outline btn-sm">← Back to Dashboard</a>
    </div>

    <% if (success != null) { %>
        <div class="alert alert-success">✅ <%= success %></div>
    <% } %>
    <% if (error != null) { %>
        <div class="alert alert-error">⚠️ <%= error %></div>
    <% } %>

    <div class="detail-grid">
        <!-- Left: Complaint Details -->
        <div>
            <div class="card" style="margin-bottom:1.5rem;">
                <div class="card-header"><span class="card-title">📋 Complaint Details</span></div>
                <div class="card-body">
                    <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem; margin-bottom:1rem;">
                        <div class="detail-item">
                            <div class="detail-label">Complaint No.</div>
                            <div class="detail-value complaint-no"><%= c.getComplaintNo() %></div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">Submitted By</div>
                            <div class="detail-value"><strong><%= c.getUserFullName() %></strong><br><span style="font-size:0.82rem; color:#6c757d;">@<%= c.getUserName() %></span></div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">Category</div>
                            <div class="detail-value"><%= c.getCategory() %></div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">Submitted On</div>
                            <div class="detail-value" style="font-size:0.88rem;"><%= c.getCreatedAt() %></div>
                        </div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Subject</div>
                        <div class="detail-value" style="font-weight:600; font-size:1.05rem;"><%= c.getSubject() %></div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Full Description</div>
                        <div class="detail-value" style="background:#f8f9fa; padding:1rem; border-radius:8px; line-height:1.7;"><%= c.getDescription() %></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right: Update Status -->
        <div>
            <div class="card">
                <div class="card-header"><span class="card-title">🔧 Update Status</span></div>
                <div class="card-body">
                    <form action="admin" method="post">
                        <input type="hidden" name="action" value="updateStatus">
                        <input type="hidden" name="complaintId" value="<%= c.getId() %>">

                        <div class="form-group">
                            <label class="form-label">Change Status <span>*</span></label>
                            <select name="status" class="form-control" required>
                                <option value="PENDING" <%= "PENDING".equals(c.getStatus()) ? "selected" : "" %>>⏳ Pending</option>
                                <option value="IN_PROGRESS" <%= "IN_PROGRESS".equals(c.getStatus()) ? "selected" : "" %>>🔄 In Progress</option>
                                <option value="RESOLVED" <%= "RESOLVED".equals(c.getStatus()) ? "selected" : "" %>>✅ Resolved</option>
                                <option value="REJECTED" <%= "REJECTED".equals(c.getStatus()) ? "selected" : "" %>>❌ Rejected</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Admin Remarks / Response</label>
                            <textarea name="remarks" class="form-control" rows="5"
                                placeholder="Add your response or notes for the citizen..."><%= c.getAdminRemarks() != null ? c.getAdminRemarks() : "" %></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary" style="width:100%; justify-content:center;">
                            💾 Save Update
                        </button>
                    </form>

                    <!-- Current Status Info -->
                    <div style="margin-top:1.5rem; padding:1rem; background:#f8f9fa; border-radius:8px;">
                        <div class="detail-label">Current Status</div>
                        <div style="margin-top:6px;">
                            <span class="badge <%= c.getStatusBadgeClass() %>" style="font-size:0.85rem; padding:6px 16px;"><%= c.getStatus().replace("_"," ") %></span>
                        </div>
                        <% if (c.getAdminRemarks() != null && !c.getAdminRemarks().isEmpty()) { %>
                            <div style="margin-top:10px; font-size:0.85rem; color:#495057;">
                                <strong>Previous remarks:</strong><br><%= c.getAdminRemarks() %>
                            </div>
                        <% } %>
                        <div style="margin-top:8px; font-size:0.78rem; color:#adb5bd;">
                            Last updated: <%= c.getUpdatedAt() %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
