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
import com.dao.AdminItemDao;


@Controller
public class AdminItemController {
	
	@Autowired
	AdminItemDao dao;
	
	/*
	 * @RequestMapping(value = "/requestedItem", method = RequestMethod.GET) public
	 * String showRequestedItems(Model model) { // Fetch items with "requested"
	 * status from the database List<AdminItem> requestedItems =
	 * dao.getRequestedItems();
	 * 
	 * // Add the items to the model to pass to the JSP page
	 * model.addAttribute("requestedItems", requestedItems);
	 * 
	 * // Return the name of the JSP page to display the items return
	 * "adminjsp/requestedItems"; }
	 */
	
	@RequestMapping("/requestedItems")
	public String showRequestedItems(Model model) {
		return "adminjsp/requestedItems";
	}
	
	@RequestMapping("/acceptedItem")
	public String showAcceptedItems() {
		return "adminjsp/acceptedItems";
				
	}
	

}
