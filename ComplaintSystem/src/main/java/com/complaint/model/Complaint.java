package com.complaint.model;

import java.sql.Timestamp;

public class Complaint {
    private int id;
    private String complaintNo;
    private int userId;
    private String userName;       // joined from users table
    private String userFullName;   // joined from users table
    private String category;
    private String subject;
    private String description;
    private String status;
    private String priority;
    private String adminRemarks;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public Complaint() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getComplaintNo() { return complaintNo; }
    public void setComplaintNo(String complaintNo) { this.complaintNo = complaintNo; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public String getUserFullName() { return userFullName; }
    public void setUserFullName(String userFullName) { this.userFullName = userFullName; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }

    public String getAdminRemarks() { return adminRemarks; }
    public void setAdminRemarks(String adminRemarks) { this.adminRemarks = adminRemarks; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    public String getStatusBadgeClass() {
        switch (status) {
            case "PENDING":     return "badge-pending";
            case "IN_PROGRESS": return "badge-progress";
            case "RESOLVED":    return "badge-resolved";
            case "REJECTED":    return "badge-rejected";
            default:            return "badge-pending";
        }
    }

    public String getPriorityBadgeClass() {
        switch (priority) {
            case "HIGH":   return "priority-high";
            case "MEDIUM": return "priority-medium";
            case "LOW":    return "priority-low";
            default:       return "priority-medium";
        }
    }
}
