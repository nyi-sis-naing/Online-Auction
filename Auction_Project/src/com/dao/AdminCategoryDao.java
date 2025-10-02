package com.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

import com.beans.AdminCategory;


public class AdminCategoryDao {
	
	JdbcTemplate template;
	  
	public void setTemplate(JdbcTemplate template) {
	    this.template = template;
	}
	
	public int SaveCategory(String newCategory) {
	    String sql = "INSERT INTO Categories (CategoryName) VALUES(?)";
	    return template.update(sql, new Object[]{newCategory});
	}
	
	
	public List<AdminCategory> getCategories(int start) {
	    String sql = "SELECT * FROM Categories ORDER BY CategoryID ASC LIMIT 2 OFFSET ?";

	    return template.query(sql, new Object[]{start}, new RowMapper<AdminCategory>() {
	        @Override
	        public AdminCategory mapRow(ResultSet rs, int rowNum) throws SQLException {
	            AdminCategory category = new AdminCategory();
	            category.setCategoryID(rs.getInt("CategoryID")); // Corrected column name
	            category.setCategoryName(rs.getString("CategoryName")); // Corrected column name

	            return category;
	        }
	    });
	}
	
	public int getTotalCategoryCount() {
	    String sql = "SELECT COUNT(*) FROM Categories";
	    return template.queryForObject(sql, Integer.class);
	}

}
