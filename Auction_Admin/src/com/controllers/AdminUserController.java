package com.controllers;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.ui.Model;

import com.beans.AdminItem;
import com.beans.AdminUser;
import com.beans.AdminUserAuctionRecords;

import com.dao.AdminUserDao;

@Controller

public class AdminUserController {
	
    @Autowired
    
    AdminUserDao dao;
    
    @RequestMapping("/viewUsers/{page}")
    public String viewUsers(@PathVariable int page, Model m){
    	
        int totalUsers = dao.getTotalUsersCount();
        int totalPages = (int) Math.ceil(totalUsers / 5.0);
        
        int start = (page - 1) * 5;
        List<AdminUser> users = dao.getUsers(start);
        
        m.addAttribute("currentPage", page);  // Add currentPage to the model
        m.addAttribute("totalPages", totalPages);  // Add totalPages to the model
        m.addAttribute("users", users);
        
        return "adminjsp/Users";
    }

    
    @RequestMapping(value="/viewUsersDetail/{userID}")
    public String viewUsersDetail(@PathVariable int userID, Model m) {
        AdminUser userEach = dao.getUsersDetail(userID);
        m.addAttribute("userEach", userEach);
        
        List<AdminUserAuctionRecords> secondStageRecords = dao.getSecondStageRecord(userID);
        m.addAttribute("secondStageRecords", secondStageRecords);
        
        List<AdminUserAuctionRecords> firstStageRecords = dao.getFirstStageRecord(userID);
        m.addAttribute("firstStageRecords", firstStageRecords);
        
        List<AdminItem> items = dao.getItems(userID);
        m.addAttribute("items", items);
        
        return "adminjsp/UsersDetail";
    }
    
    @RequestMapping(value="/UsersDelete/{userID}", method = RequestMethod.GET)
    public String UsersDelete(@PathVariable int userID){
        dao.delete(userID);
        return "redirect:/viewUsers/1";
    }
    
    @RequestMapping(value = "/UsersSearch", method = RequestMethod.POST)
    public String UsersSearch(@RequestParam("searchQuery") String searchQuery, Model m) {
    	
        List<AdminUser> users = dao.searchUsers(searchQuery);
        m.addAttribute("users", users);
        m.addAttribute("searchQuery", searchQuery);
        return "adminjsp/Users";
    }

    
}
