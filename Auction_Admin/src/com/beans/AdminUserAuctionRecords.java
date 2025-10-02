package com.beans;

import java.time.LocalDateTime;

public class AdminUserAuctionRecords {
	
	private int ItemID;
	private String ItemName;
	private float CurrentBid;
	private float WinningPrice;
	private LocalDateTime BidDateTime;
	
	public int getItemID() {
	    return ItemID;
	}  
	public void setItemID(int ItemID) {
	    this.ItemID = ItemID;
	}
	
	
	public String getItemName() {
	    return ItemName;
	}  
	public void setItemName(String ItemName) {
	    this.ItemName = ItemName;
	}
	
	
	public float getCurrentBid() {
	    return CurrentBid;
	}
	public void setCurrentBid(float CurrentBid) {
	    this.CurrentBid = CurrentBid;
	}
	
	
	public float getWinningPrice() {
	    return WinningPrice;
	}
	public void setWinningPrice(float WinningPrice) {
	    this.WinningPrice = WinningPrice;
	}
	
	
	public LocalDateTime getBidDateTime() {
	    return BidDateTime;
	}
	public void setBidDateTime(LocalDateTime BidDateTime) {
	    this.BidDateTime = BidDateTime;
	}
}
