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

import com.beans.AdminCategory;
import com.dao.AdminCategoryDao;

@Controller

public class AdminCategoryController {
	@Autowired
	
	AdminCategoryDao dao;
	
	@RequestMapping("/viewCategories/{page}")
    public String viewCategories(@PathVariable int page, Model m){
    	
        int totalCategories = dao.getTotalCategoryCount();
        int totalPages = (int) Math.ceil(totalCategories / 2.0);
        
        int start = (page - 1) * 2;
        List<AdminCategory> categories = dao.getCategories(start);
        
        m.addAttribute("currentPage", page);  // Add currentPage to the model
        m.addAttribute("totalPages", totalPages);  // Add totalPages to the model
        m.addAttribute("categories", categories);
        
        return "adminjsp/Categories";
    }
	
	@RequestMapping(value = "/SaveCategory/{newCategory}")
	public String saveCategory(@PathVariable("newCategory") String newCategory, Model m) {
	    // Replace '+' with spaces
	    newCategory = newCategory.replace("+", " ");
	    
	    // Save the category
	    dao.SaveCategory(newCategory);
	    
	    // Redirect to the categories view
	    return "redirect:/viewCategories/1";
	}

}
