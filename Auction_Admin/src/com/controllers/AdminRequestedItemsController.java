package com.controllers;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.beans.AdminItem;
import com.dao.AdminRequestedItemsDao;


@Controller

public class AdminRequestedItemsController {
	
    @Autowired
    
    AdminRequestedItemsDao dao;
    
    @RequestMapping(value = "/viewRequestedItems", method=RequestMethod.GET)
    public String viewRequestedItems(Model m){
    	
        return "adminjsp/RequestedItems";
    }

    
    
    
   
    
   

    
}
