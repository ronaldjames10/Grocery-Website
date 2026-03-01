package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.mis.ConnectionProvider;
import org.model.bean.CPBean;

public class UserDao {
    public String updatePassword(String email, String newPassword) {
        Connection con = null;
        PreparedStatement pstmt = null;

        try {
            con = ConnectionProvider.createC();
            String query = "UPDATE user SET pass=? WHERE email=?";
            pstmt = con.prepareStatement(query);
            pstmt.setString(1, newPassword);
            pstmt.setString(2, email);

            int rowsAffected = pstmt.executeUpdate();

            if (rowsAffected > 0) {
                return "Password successfully changed!";
                
            } else {
                return "Failed to change password. User not found or an error occurred.";
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        } finally {
            try {
                if (pstmt != null) {
                    pstmt.close();
                }
                if (con != null) {
                    con.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public CPBean getUserByEmail(String email) {
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        CPBean user = null;

        try {
            con = ConnectionProvider.createC();
            String query = "SELECT * FROM user WHERE email=?";
            pstmt = con.prepareStatement(query);
            pstmt.setString(1, email);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                user = new CPBean();
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("pass"));
                // Add other properties as needed
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
                if (pstmt != null) {
                    pstmt.close();
                }
                if (con != null) {
                    con.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return user;
    }
}