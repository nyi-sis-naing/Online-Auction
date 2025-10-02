// UserSignupDao.java
package com.dao;

import com.beans.UserSignup;
import com.beans.Category;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class UserSignupDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // Getter for JdbcTemplate (optional, for internal use)
    public JdbcTemplate getJdbcTemplate() {
        return jdbcTemplate;
    }

    /*
     * Inserts a new user into the database.
     */
    public boolean insertUser(UserSignup userSignup) {
        // Insert user data into the users table
        String userSql = "INSERT INTO users (UserName, Password, Email, PhoneNo, Interests, Address) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            int rowsInserted = jdbcTemplate.update(userSql,
                userSignup.getUserName(),
                userSignup.getPassword(),
                userSignup.getEmail(),
                userSignup.getPhoneNo(),
                userSignup.getInterests(),
                userSignup.getAddress());

            // Check if user insertion was successful
            return rowsInserted > 0;
        } catch (Exception e) {
            e.printStackTrace(); // Log the exception or handle it appropriately
            return false;
        }
    }

    /*
     * Retrieves all categories from the database.
     */
    public List<Category> getAllCategories() {
        String sql = "SELECT CategoryID, CategoryName FROM categories"; // Replace with your actual table and column names

        try {
            return jdbcTemplate.query(sql, new RowMapper<Category>() {
                @Override
                public Category mapRow(ResultSet rs, int rowNum) throws SQLException {
                    Category category = new Category();
                    category.setId(rs.getInt("CategoryID")); // Ensure these column names match your database table
                    category.setName(rs.getString("CategoryName"));
                    return category;
                }
            });
        } catch (Exception e) {
            e.printStackTrace(); // Log the exception or handle it appropriately
            return List.of(); // Return an empty list in case of an error
        }
    }
}
