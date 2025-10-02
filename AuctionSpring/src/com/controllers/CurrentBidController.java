package com.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class CurrentBidController {

	@RequestMapping("/currentbid")
    public String showCurrentBids() {
        // This method handles GET requests to /currentbid
        return "currentbid"; // This refers to currentbid.jsp in the configured view resolver
    }
}
