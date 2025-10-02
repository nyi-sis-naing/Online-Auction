package com.dao;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

import com.beans.AdminDashboard;

public class AdminDashboardDao {
	
	JdbcTemplate template;
	  
	public void setTemplate(JdbcTemplate template) {
	    this.template = template;
	}
	
	public int[] getCount() {
		int[] counts = new int[7];
		
		String sql0 = "select count(*) from items where status='requested'";
		counts[0] = template.queryForObject(sql0, Integer.class);
		
		String sql1 = "select count(*) from items where status='accepted'";
		counts[1] = template.queryForObject(sql1, Integer.class);
		
		String sql2 = "select count(*) from items where status='ongoing'";
		counts[2] = template.queryForObject(sql2, Integer.class);
		
		String sql3 = "select count(*) from items where status='completed'";
		counts[3] = template.queryForObject(sql3, Integer.class);
		
		String sql4 = "select count(*) from Categories";
		counts[4] = template.queryForObject(sql4, Integer.class);
		
		String sql5 = "select count(*) from users";
		counts[5] = template.queryForObject(sql5, Integer.class);
		
		counts[6] = 0;
		
		return counts;
	}

}
