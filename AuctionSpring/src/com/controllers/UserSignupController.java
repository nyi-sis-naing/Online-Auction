// UserSignupController.java
package com.controllers;

import com.beans.UserSignup;
import com.beans.Category;
import com.dao.UserSignupDao;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class UserSignupController {

    @Autowired
    private UserSignupDao userSignupDao;

    @RequestMapping(value = "/usersignup", method = RequestMethod.GET)
    public String showSignupForm(Model model) {
        List<Category> categories = userSignupDao.getAllCategories();
        model.addAttribute("categories", categories);
        model.addAttribute("userSignup", new UserSignup());
        return "userSignup"; // Ensure this corresponds to your actual JSP file name
    }

    @RequestMapping(value = "/usersignup", method = RequestMethod.POST)
    public String handleSignup(@RequestParam("username") String userName,
                               @RequestParam("password") String password,
                               @RequestParam("email") String email,
                               @RequestParam("phoneNo") String phoneNo,
                               @RequestParam("address") String address,
                               @RequestParam(value = "categories", required = false) CharSequence[] selectedCategories,
                               Model model) {

        String interests = selectedCategories != null ? String.join(",", selectedCategories) : "";

        UserSignup userSignup = new UserSignup();
        userSignup.setUserName(userName);
        userSignup.setPassword(password);
        userSignup.setEmail(email);
        userSignup.setPhoneNo(phoneNo);
        userSignup.setAddress(address);
        userSignup.setInterests(interests);

        boolean isInserted = userSignupDao.insertUser(userSignup);

        if (isInserted) {
            return "redirect:/home"; // Redirect on successful signup
        } else {
            model.addAttribute("error", "Signup failed. Please try again.");
            return "userSignup"; // Remain on signup page if failed
        }
    }
}
