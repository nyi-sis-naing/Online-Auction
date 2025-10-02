package com.controllers;

import com.beans.UserLogin;
import com.dao.UserLoginDao;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.Optional;

@Controller
public class UserLoginController {

    @Autowired
    private UserLoginDao userLoginDao;

    /*
     * It displays the login form for the user.
     */
    @RequestMapping(value = "/userlogin", method = RequestMethod.GET)
    public String showLoginForm(Model model) {
        model.addAttribute("userLogin", new UserLogin()); // Adding a new UserLogin object for the form
        return "userLogin"; // Corresponds to userLogin.jsp
    }

    /*
     * It handles the login form submission.
     * The @RequestParam extracts the form data for email and password.
     */
    @RequestMapping(value = "/userlogin", method = RequestMethod.POST)
    public String handleLogin(@RequestParam("email") String email,
                              @RequestParam("password") String password,
                              HttpSession session,
                              Model model) {
        email = email.trim();
        password = password.trim();
        
        String validationResult = userLoginDao.validateUser(email, password);

        switch (validationResult) {
        	case "SUCCESS":
	            UserLogin userLogin = userLoginDao.findUserByEmail(email); // Get full user details
	            session.setAttribute("userId", userLogin.getId());
	            session.setAttribute("userName", userLogin.getEmail()); // You might want to use a different field for name
	            return "redirect:/userprofile";
            case "INVALID_PASSWORD":
                model.addAttribute("error", "Invalid password");
                return "userLogin";
            case "INVALID_EMAIL":
                model.addAttribute("error", "Email not found");
                return "userLogin";
            case "ERROR":
            default:
                model.addAttribute("error", "An error occurred during login");
                return "userLogin";
        }
    }

}
