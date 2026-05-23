package wishcraft.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import wish.dbutils.DBConnection;
import wishcraft.beans.FeedBack;
import wishcraft.beans.UserDetails;

public class UserDao {

    // Method to add feedback
    public int addFeedback(FeedBack c) {
        int status = 0;
        String query = "INSERT INTO feedback(name, email, rating, remarks, date) VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.openConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, c.getName());
            ps.setString(2, c.getEmail());
            ps.setString(3, c.getRating());
            ps.setString(4, c.getRemarks());
            ps.setDate(5, c.getDate());

            System.out.println("Executing: " + ps);
            status = ps.executeUpdate();

        } catch (SQLException se) {
            se.printStackTrace();
        }

        return status;
    }

    // Method to register a user
    public int registerUser(UserDetails user) {
        int status = 0;
        String insertQuery = "INSERT INTO user_details(email, password, name, phone, city, profile_pic) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.openConnection();
             PreparedStatement ps = con.prepareStatement(insertQuery)) {

            ps.setString(1, user.getEmail());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getName());
            ps.setString(4, user.getPhone());
            ps.setString(5, user.getCity());
            ps.setString(6, user.getProfile_pic());

            System.out.println("Executing: " + ps);
            status = ps.executeUpdate();

        } catch (SQLException se) {
            se.printStackTrace();
        }

        return status;
    }

    // Method for user login
    public boolean userLogin(String userEmail, String userPass) {
        Connection con = DBConnection.openConnection();
        String selectQuery = "SELECT * FROM user_details WHERE email = ? AND password = ?";
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            ps = con.prepareStatement(selectQuery);
            ps.setString(1, userEmail);
            ps.setString(2, userPass);
            System.out.println(ps);

            rs = ps.executeQuery();
            if (rs.next()) {
                return true;
            }

        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
        }

        return false;
    }

    // Method to fetch user profile
    public UserDetails userProfile(String userEmail) {
        Connection con = DBConnection.openConnection();
        String selectQuery = "SELECT * FROM user_details WHERE email = ?";
        PreparedStatement ps = null;
        ResultSet rs = null;
        UserDetails user = null;

        try {
            ps = con.prepareStatement(selectQuery);
            ps.setString(1, userEmail);
            System.out.println(ps);

            rs = ps.executeQuery();
            if (rs.next()) {
                user = new UserDetails();
                user.setEmail(userEmail);
                user.setName(rs.getString("name"));
                user.setPhone(rs.getString("phone"));
                user.setCity(rs.getString("city"));
                user.setProfile_pic(rs.getString("profile_pic"));
            }

        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
        }

        return user;
    }

    // Method to update user profile (city and phone)
    public int editProfile(UserDetails user) {
        int status = 0;
        Connection con = DBConnection.openConnection();
        String updateQuery = "UPDATE user_details SET city = ?, phone = ? WHERE email = ?";
        PreparedStatement ps = null;

        try {
            ps = con.prepareStatement(updateQuery);
            ps.setString(1, user.getCity());
            ps.setString(2, user.getPhone());
            ps.setString(3, user.getEmail());
            System.out.println(ps);

            status = ps.executeUpdate();

        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
        }

        return status;
    }

	public boolean checkEmail(String emailId) {
		// TODO Auto-generated method stub
		return false;
	}
}
