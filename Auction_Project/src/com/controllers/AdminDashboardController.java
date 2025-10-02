package com.controllers;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.dao.AdminDashboardDao;

@Controller

public class AdminDashboardController {
	
	 @Autowired
	 
	 AdminDashboardDao dao;
	 
	 @RequestMapping("/viewDashboard")
	 public String viewDashboard(Model m){
		int[] counts = dao.getCount();
		m.addAttribute("counts",counts);
	    return "adminjsp/dashboard";
	 }

}
