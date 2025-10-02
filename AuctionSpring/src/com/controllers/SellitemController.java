package com.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class SellitemController {

	@RequestMapping("/sellanitem")
    public String showsellanitem() {
        // This method handles GET requests to /currentbid
        return "sellanitem"; // This refers to currentbid.jsp in the configured view resolver
    }
}
