package com.dao;

import com.beans.Item;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

@Repository
public class ItemDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Method to fetch items based on category IDs
    public List<Item> getItemsByCategories(List<Integer> categoryIds) {
        String sql = "SELECT * FROM Items WHERE CategoryID IN (" +
                String.join(",", categoryIds.stream().map(String::valueOf).toArray(String[]::new)) + ")";

        return jdbcTemplate.query(sql, new RowMapper<Item>() {
            @Override
            public Item mapRow(ResultSet rs, int rowNum) throws SQLException {
                Item item = new Item();
                item.setItemId(rs.getInt("ItemID"));
                item.setItemName(rs.getString("ItemName"));
                item.setSellerId(rs.getInt("SellerID"));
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
