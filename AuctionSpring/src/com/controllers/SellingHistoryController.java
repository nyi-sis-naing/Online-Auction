package com.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class SellingHistoryController {

	@RequestMapping("/sellingHistory")
    public String showsellingHistory() {
        // This method handles GET requests to /currentbid
        return "sellingHistory"; // This refers to currentbid.jsp in the configured view resolver
    }
}
