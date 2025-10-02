package com.beans;

import java.time.LocalDateTime;

public class AdminUser {
	private int UserID;
	private String UserName;
	private String Password;
	private String Email;
	private LocalDateTime RegDate;
	private String PhoneNo;
	private String Interests;
	private String Address;
	
	public int getUserID() {
	    return UserID;
	}  
	public void setUserID(int UserID) {
	    this.UserID = UserID;
	}
	
	
	public String getUserName() {
	    return UserName;
	}  
	public void setUserName(String UserName) {
	    this.UserName = UserName;
	}
	
	
	public String getPassword() {
	    return Password;
	}
	public void setPassword(String Password) {
	    this.Password = Password;
	}
	
	
	public String getEmail() {
	    return Email;
	}
	public void setEmail(String Email) {
	    this.Email = Email;
	}
	
	
	public LocalDateTime getRegDate() {
	    return RegDate;
	}
	public void setRegDate(LocalDateTime RegDate) {
	    this.RegDate = RegDate;
	}
	
	
	public String getPhoneNo() {
	    return PhoneNo;
	}
	public void setPhoneNo(String PhoneNo) {
	    this.PhoneNo = PhoneNo;
	}
	
	
	public String getInterests() {
	    return Interests;
	}
	public void setInterests(String Interests) {
	    this.Interests = Interests;
	}
	
	
	public String getAddress() {
	    return Address;
	}
	public void setAddress(String Address) {
	    this.Address = Address;
	}
}