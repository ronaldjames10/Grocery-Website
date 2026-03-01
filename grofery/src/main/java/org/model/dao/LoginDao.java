package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import org.mis.ConnectionProvider;
import org.model.bean.UserBean;

public class LoginDao {
    public boolean login(UserBean bean) {
        String email = bean.getEmail();
        String pass = bean.getPass();

        Connection con;
        PreparedStatement pstm;
        ResultSet rs;
        boolean status = false;
        try {
            con = ConnectionProvider.createC();
            pstm = con.prepareStatement("select * from user where email=? and pass=?");
            pstm.setString(1, email);
            pstm.setString(2, pass);

            rs = pstm.executeQuery();
            status = rs.next();

        } catch (Exception e) {
            e.printStackTrace(); // Add proper exception handling
        }
        return status;
    }

    public String getFirstName(String email) {
        String firstName = null;

        try (Connection con = ConnectionProvider.createC();
             PreparedStatement pstm = con.prepareStatement("select fname from user where email=?")) {
            pstm.setString(1, email);

            try (ResultSet rs = pstm.executeQuery()) {
                if (rs.next()) {
                    firstName = rs.getString("fname");
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); // Add proper exception handling
        }

        return firstName;
    }

    public String getLastName(String email) {
        String lastName = null;

        try (Connection con = ConnectionProvider.createC();
             PreparedStatement pstm = con.prepareStatement("select lname from user where email=?")) {
            pstm.setString(1, email);

            try (ResultSet rs = pstm.executeQuery()) {
                if (rs.next()) {
                    lastName = rs.getString("lname");
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); // Add proper exception handling
        }

        return lastName;
    }
    public String getPhoneNumber(String email) {
        String phoneNumber = null;

        try (Connection con = ConnectionProvider.createC();
             PreparedStatement pstm = con.prepareStatement("select phno from user where email=?")) {
            pstm.setString(1, email);

            try (ResultSet rs = pstm.executeQuery()) {
                if (rs.next()) {
                    phoneNumber = rs.getString("phno");
                }
            }
        } catch (Exception e) {
            e.printStackTrace(); // Add proper exception handling
        }

        return phoneNumber;
    }
   
}
