package com.complaint.dao;

import com.complaint.model.Complaint;
import com.complaint.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ComplaintDAO {

    // Generate unique complaint number: CMP-YYYY-XXXX
    private String generateComplaintNo() {
        java.time.LocalDate today = java.time.LocalDate.now();
        String year = String.valueOf(today.getYear());
        String sql = "SELECT COUNT(*) FROM complaints WHERE YEAR(created_at) = ?";
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, year);
            ResultSet rs = ps.executeQuery();
            int count = rs.next() ? rs.getInt(1) + 1 : 1;
            return String.format("CMP-%s-%04d", year, count);
        } catch (SQLException e) {
            e.printStackTrace();
            return "CMP-" + year + "-" + System.currentTimeMillis();
        } finally {
            DBConnection.closeConnection(con);
        }
    }

    // Submit new complaint
    public boolean submitComplaint(Complaint c) {
        String sql = "INSERT INTO complaints (complaint_no, user_id, category, subject, description, priority) VALUES (?, ?, ?, ?, ?, ?)";
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            c.setComplaintNo(generateComplaintNo());
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, c.getComplaintNo());
            ps.setInt(2, c.getUserId());
            ps.setString(3, c.getCategory());
            ps.setString(4, c.getSubject());
            ps.setString(5, c.getDescription());
            ps.setString(6, c.getPriority());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(con);
        }
    }

    // Get complaints by user ID
    public List<Complaint> getComplaintsByUser(int userId) {
        List<Complaint> list = new ArrayList<>();
        String sql = "SELECT c.*, u.username, u.full_name FROM complaints c " +
                     "JOIN users u ON c.user_id = u.id WHERE c.user_id = ? ORDER BY c.created_at DESC";
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapComplaint(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(con);
        }
        return list;
    }

    // Get ALL complaints (for admin)
    public List<Complaint> getAllComplaints() {
        List<Complaint> list = new ArrayList<>();
        String sql = "SELECT c.*, u.username, u.full_name FROM complaints c " +
                     "JOIN users u ON c.user_id = u.id ORDER BY c.created_at DESC";
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);
            while (rs.next()) {
                list.add(mapComplaint(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(con);
        }
        return list;
    }

    // Get complaints filtered by status (for admin)
    public List<Complaint> getComplaintsByStatus(String status) {
        List<Complaint> list = new ArrayList<>();
        String sql = "SELECT c.*, u.username, u.full_name FROM complaints c " +
                     "JOIN users u ON c.user_id = u.id WHERE c.status = ? ORDER BY c.created_at DESC";
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapComplaint(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(con);
        }
        return list;
    }

    // Get single complaint by ID
    public Complaint getComplaintById(int id) {
        String sql = "SELECT c.*, u.username, u.full_name FROM complaints c " +
                     "JOIN users u ON c.user_id = u.id WHERE c.id = ?";
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapComplaint(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(con);
        }
        return null;
    }

    // Admin: update status + remarks
    public boolean updateComplaintStatus(int id, String status, String remarks) {
        String sql = "UPDATE complaints SET status = ?, admin_remarks = ?, updated_at = NOW() WHERE id = ?";
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setString(2, remarks);
            ps.setInt(3, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(con);
        }
    }

    // Count complaints by status (for dashboard cards)
    public int countByStatus(String status) {
        String sql = status.equals("ALL") ?
                "SELECT COUNT(*) FROM complaints" :
                "SELECT COUNT(*) FROM complaints WHERE status = ?";
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            if (!status.equals("ALL")) ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(con);
        }
        return 0;
    }

    // Map ResultSet row to Complaint object
    private Complaint mapComplaint(ResultSet rs) throws SQLException {
        Complaint c = new Complaint();
        c.setId(rs.getInt("id"));
        c.setComplaintNo(rs.getString("complaint_no"));
        c.setUserId(rs.getInt("user_id"));
        c.setUserName(rs.getString("username"));
        c.setUserFullName(rs.getString("full_name"));
        c.setCategory(rs.getString("category"));
        c.setSubject(rs.getString("subject"));
        c.setDescription(rs.getString("description"));
        c.setStatus(rs.getString("status"));
        c.setPriority(rs.getString("priority"));
        c.setAdminRemarks(rs.getString("admin_remarks"));
        c.setCreatedAt(rs.getTimestamp("created_at"));
        c.setUpdatedAt(rs.getTimestamp("updated_at"));
        return c;
    }
}
