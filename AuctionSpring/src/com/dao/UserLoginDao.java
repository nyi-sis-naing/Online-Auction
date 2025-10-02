package com.dao;

import com.beans.UserLogin;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataAccessException;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;

@Repository
public class UserLoginDao {

    @Autowired
    private JdbcTemplate jdbcTemplate; // Ensure this is injected properly

    // Setter for JdbcTemplate (optional if not using constructor injection)
    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // Getter for JdbcTemplate (optional, for internal use)
    public JdbcTemplate getJdbcTemplate() {
        return jdbcTemplate;
    }

    // Validates the user credentials by checking the email and password against the database records.
    public String validateUser(String email, String password) {
        String sql = "SELECT * FROM users WHERE Email = ?";
        try {
            UserLogin userLogin = jdbcTemplate.queryForObject(sql, new Object[]{email}, new UserLoginRowMapper());

            if (userLogin != null) {
                if (password.equals(userLogin.getPassword())) {
                    return "SUCCESS"; // Indicates successful login
                } else {
                    return "INVALID_PASSWORD"; // Indicates password is incorrect
                }
            } else {
                return "INVALID_EMAIL"; // Indicates email is incorrect
            }
        } catch (EmptyResultDataAccessException e) {
            return "INVALID_EMAIL"; // No user found
        } catch (DataAccessException e) {
            return "ERROR"; // Database access error
        } catch (Exception e) {
            return "ERROR"; // General error
        }
    }

    // Finds a user by email
    public UserLogin findUserByEmail(String email) {
        String sql = "SELECT * FROM users WHERE Email = ?";
        try {
            return jdbcTemplate.queryForObject(sql, new Object[]{email}, new UserLoginRowMapper());
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    // Finds a user by ID
    public UserLogin findUserById(int userId) {
        String sql = "SELECT * FROM users WHERE UserID = ?";
        try {
            return jdbcTemplate.queryForObject(sql, new Object[]{userId}, new UserLoginRowMapper());
        } catch (EmptyResultDataAccessException e) {
            return null;
        } catch (DataAccessException e) {
            return null;
        } catch (Exception e) {
            return null;
        }
    }

    // RowMapper for mapping ResultSet to UserLogin object
    private static class UserLoginRowMapper implements RowMapper<UserLogin> {
        @Override
        public UserLogin mapRow(ResultSet rs, int rowNum) throws SQLException {
            UserLogin userLogin = new UserLogin();
            userLogin.setId(rs.getInt("UserID"));
            userLogin.setUserName(rs.getString("UserName"));
            userLogin.setEmail(rs.getString("Email"));
            userLogin.setPassword(rs.getString("Password"));
            userLogin.setAddress(rs.getString("Address"));
            userLogin.setPhoneNo(rs.getString("PhoneNo")); // Ensure UserLogin class has this method
            userLogin.setInterests(rs.getString("Interests")); // Ensure UserLogin class has this method
            return userLogin;
        }
    }
}
