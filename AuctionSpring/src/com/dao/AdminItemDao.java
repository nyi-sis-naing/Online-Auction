package com.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.List;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

import com.beans.AdminItem;

public class AdminItemDao {
	JdbcTemplate jdbcTemplate;
	  
	public void setTemplate(JdbcTemplate template) {
	    this.jdbcTemplate = template;
	}
	
	/// Method to fetch items with "requested" status
    public List<AdminItem> getRequestedItems() {
        String sql = "SELECT * FROM items WHERE Status = 'requested'";

        return jdbcTemplate.query(sql, new RowMapper<AdminItem>() {
            @Override
            public AdminItem mapRow(ResultSet rs, int rowNum) throws SQLException {
                AdminItem item = new AdminItem();
                item.setItemId(rs.getInt("ItemID"));
                item.setItemName(rs.getString("ItemName"));
                item.setDescription(rs.getString("Description"));
                item.setImage(rs.getBytes("Image"));
                item.setCategoryId(rs.getInt("CategoryID"));
                item.setInitialPrice(rs.getBigDecimal("InitialPrice"));
                item.setWinningPrice(rs.getBigDecimal("WinningPrice"));
                item.setStartDateTime(rs.getTimestamp("StartDateTime").toLocalDateTime());
                item.setEndDateTime(rs.getTimestamp("EndDateTime").toLocalDateTime());
                item.setStatus(rs.getString("Status"));
                return item;
            }
        });
    }

}
