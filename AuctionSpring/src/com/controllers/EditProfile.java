package com.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class EditProfile {

	@RequestMapping("/editProfile")
    public String showeditProfile() {
        return "editProfile"; 
    }
}
