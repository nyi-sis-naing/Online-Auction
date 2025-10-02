package com.dao;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.List;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

import com.beans.AdminUser;
import com.beans.AdminItem;
import com.beans.AdminUserAuctionRecords;

public class AdminUserDao {
	JdbcTemplate template;
	  
	public void setTemplate(JdbcTemplate template) {
	    this.template = template;
	}
	
	public List<AdminUser> getUsers(int start) {
	    String sql = "SELECT * FROM users LIMIT 5 OFFSET ?";
	    
	    return template.query(sql, new Object[]{start}, new RowMapper<AdminUser>() {
	        @Override
	        public AdminUser mapRow(ResultSet rs, int rowNum) throws SQLException {
	            AdminUser user = new AdminUser();
	            user.setUserID(rs.getInt("userID"));
	            user.setUserName(rs.getString("userName"));
	            user.setPassword(rs.getString("password"));
	            user.setEmail(rs.getString("email"));
	            user.setRegDate(rs.getTimestamp("regDate").toLocalDateTime());
	            user.setPhoneNo(rs.getString("phoneNo"));
	            user.setInterests(rs.getString("interests"));
	            user.setAddress(rs.getString("address"));
	            return user;
	        }
	    });
	}
	
	
	public int getTotalUsersCount() {
	    String sql = "SELECT COUNT(*) FROM users";
	    return template.queryForObject(sql, Integer.class);
	}


	
	public AdminUser getUsersDetail(int userID) {
	    String sql = "SELECT * FROM users WHERE UserID = ?";
	    return template.queryForObject(sql, new Object[]{userID}, new BeanPropertyRowMapper<>(AdminUser.class));
	}
	
	public List<AdminUserAuctionRecords> getSecondStageRecord(int userID) {
		String sql = "select ssb.itemID, i.itemName, ssb.currentBid, i.WinningPrice, ssb.biddatetimea"
				+ " from second_stage_bids ssb, items i where i.status = 'completed' and ssb.itemid = i.itemid and ssb.userid = " + userID;
        
        return template.query(sql, new RowMapper<AdminUserAuctionRecords>() {
            @Override
            public AdminUserAuctionRecords mapRow(ResultSet rs, int rowNum) throws SQLException {
            	AdminUserAuctionRecords secondStageRecords = new AdminUserAuctionRecords();
            	secondStageRecords.setItemID(rs.getInt("ItemID"));
            	secondStageRecords.setItemName(rs.getString("ItemName"));
            	secondStageRecords.setCurrentBid(rs.getFloat("CurrentBid"));
            	secondStageRecords.setWinningPrice(rs.getFloat("WinningPrice"));
            	secondStageRecords.setBidDateTime(rs.getTimestamp("BidDateTimeA").toLocalDateTime());
                return secondStageRecords;
            }
        });
	}
	
	public List<AdminUserAuctionRecords> getFirstStageRecord(int userID) {
	    String sql = "SELECT fsb.itemID, i.itemName, fsb.currentBid, i.WinningPrice, fsb.bidDateTime " +
	                 "FROM First_Stage_Bids fsb " +
	                 "JOIN Items i ON fsb.itemID = i.itemID " +
	                 "LEFT JOIN Second_Stage_Bids ssb ON fsb.itemID = ssb.itemID AND fsb.userID = ssb.userID " +
	                 "WHERE i.status = 'completed' and fsb.userID = ? AND ssb.itemID IS NULL";

	    return template.query(sql, new Object[]{userID}, new RowMapper<AdminUserAuctionRecords>() {
	        @Override
	        public AdminUserAuctionRecords mapRow(ResultSet rs, int rowNum) throws SQLException {
	            AdminUserAuctionRecords firstStageRecord = new AdminUserAuctionRecords();
	            firstStageRecord.setItemID(rs.getInt("itemID"));
	            firstStageRecord.setItemName(rs.getString("itemName"));
	            firstStageRecord.setCurrentBid(rs.getFloat("currentBid"));
	            firstStageRecord.setWinningPrice(rs.getFloat("winningPrice"));
	            firstStageRecord.setBidDateTime(rs.getTimestamp("bidDateTime").toLocalDateTime());
	            return firstStageRecord;
	        }
	    });
	}
	
	public List<AdminItem> getItems(int userID) {
        String sql = "SELECT ItemID, ItemName, InitialPrice, WinningPrice, EndDateTime " +
                     "FROM Items WHERE Status = 'Completed' AND SellerID = ?";

        return template.query(sql, new Object[]{userID}, new RowMapper<AdminItem>() {
            @Override
            public AdminItem mapRow(ResultSet rs, int rowNum) throws SQLException {
                AdminItem item = new AdminItem();
                item.setItemID(rs.getInt("ItemID"));
                item.setItemName(rs.getString("ItemName"));
                item.setInitialPrice(rs.getBigDecimal("InitialPrice"));
                item.setWinningPrice(rs.getBigDecimal("WinningPrice"));
                item.setEndDateTime(rs.getTimestamp("EndDateTime").toLocalDateTime());
                return item;
            }
        });
    }
	
	public int delete(int userID){
	    String sql = "delete from users where UserID = " + userID;
	    return template.update(sql);
	}
	
	
	public List<AdminUser> searchUsers(String searchQuery) {
        String sql = "SELECT * FROM users WHERE " +
                     "CAST(userID AS CHAR) LIKE ? OR " +
                     "userName LIKE ? OR " +
                     "email LIKE ? OR " +
                     "address LIKE ?";

        String likePattern = "%" + searchQuery + "%";
        
        return template.query(sql, new Object[]{likePattern, likePattern, likePattern, likePattern},
            new RowMapper<AdminUser>() {
                @Override
                public AdminUser mapRow(ResultSet rs, int rowNum) throws SQLException {
                    AdminUser user = new AdminUser();
                    user.setUserID(rs.getInt("userID"));
                    user.setUserName(rs.getString("userName"));
                    user.setPassword(rs.getString("password"));
                    user.setEmail(rs.getString("email"));
                    user.setRegDate(rs.getTimestamp("regDate").toLocalDateTime());
                    user.setPhoneNo(rs.getString("phoneNo"));
                    user.setInterests(rs.getString("interests"));
                    user.setAddress(rs.getString("address"));
                    return user;
                }
            });
    }
	
}
