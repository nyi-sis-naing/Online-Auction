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
	    String sql = "SELECT * FROM Categories ORDER BY CategoryID ASC LIMIT 5 OFFSET ?";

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
	
	public List<AdminCategory> getCategoriesAll() {
	    String sql = "SELECT CategoryName FROM Categories";

	    return template.query(sql, new Object[]{}, new RowMapper<AdminCategory>() {
	        @Override
	        public AdminCategory mapRow(ResultSet rs, int rowNum) throws SQLException {
	            AdminCategory categoryAll = new AdminCategory();
	           
	            categoryAll.setCategoryName(rs.getString("CategoryName"));

	            return categoryAll;
	        }
	    });
	}
	
	public int getTotalCategoryCount() {
	    String sql = "SELECT COUNT(*) FROM Categories";
	    return template.queryForObject(sql, Integer.class);
	}
	
	
	public List<AdminCategory> searchCategory(String searchQuery) {
	    
	    String sql = "SELECT * FROM Categories WHERE " +
	                 "CAST(CategoryID AS CHAR) LIKE ? OR " +
	                 "CategoryName LIKE ? " +
	                 "ORDER BY CategoryID ASC";

	    // Create the search pattern for LIKE clause
	    String likePattern = "%" + searchQuery + "%";

	    // Execute the query and map the results to AdminCategory objects
	    return template.query(sql, new Object[]{likePattern, likePattern},
	        new RowMapper<AdminCategory>() {
	            @Override
	            public AdminCategory mapRow(ResultSet rs, int rowNum) throws SQLException {
	                AdminCategory category = new AdminCategory();
	                category.setCategoryID(rs.getInt("CategoryID"));
	                category.setCategoryName(rs.getString("CategoryName"));
	                return category;
	            }
	        });
	}
	
	
//	public int delete(int categoryID){
//	    String sql = "delete from Categories where CategoryID = " + categoryID;
//	    return template.update(sql);
//	}
	
	
	public int updateCategory(String currentCategoryName, String newCategoryName) {
	    String sql = "UPDATE Categories SET CategoryName = ? WHERE CategoryName = ?";
	    return template.update(sql, newCategoryName, currentCategoryName);
	}

}
