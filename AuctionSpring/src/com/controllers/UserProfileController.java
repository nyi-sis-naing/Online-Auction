package com.controllers;

import com.beans.Item;
import com.beans.UserLogin;
import com.dao.ItemDao;
import com.dao.UserLoginDao;
import com.dao.UserStatisticsDao;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Controller
public class UserProfileController {

    @Autowired
    private UserLoginDao userLoginDao;

    @Autowired
    private UserStatisticsDao userStatisticsDao;

    @Autowired
    private ItemDao itemDao;

    @RequestMapping("/userprofile")
    public String showUserProfile(HttpServletRequest request, Model model) {
        // Retrieve the user ID from the session
        HttpSession session = request.getSession(false);
        if (session != null) {
            Integer userId = (Integer) session.getAttribute("userId");

            if (userId != null) {
                // Fetch user details
                UserLogin user = userLoginDao.findUserById(userId);

                if (user != null) {
                    // Add user details to the model
                    model.addAttribute("userName", user.getUserName());
                    model.addAttribute("phoneNo", user.getPhoneNo());
                    model.addAttribute("email", user.getEmail());
                    model.addAttribute("address", user.getAddress());

                    // Process interests
                    String interests = user.getInterests() != null ? user.getInterests() : "";
                    List<Integer> categoryIds = Arrays.stream(interests.split(","))
                                                       .map(String::trim)
                                                       .filter(s -> !s.isEmpty())
                                                       .map(Integer::parseInt)
                                                       .collect(Collectors.toList());

                    // Fetch items based on user interests
                    List<Item> suggestedItems = itemDao.getItemsByCategories(categoryIds);
                    model.addAttribute("suggestedItems", suggestedItems);

                    // Fetch profile statistics
                    int currentBids = userStatisticsDao.getCurrentBids(userId);
                    int itemsSold = userStatisticsDao.getItemsSold(userId);
                    int itemsPurchased = userStatisticsDao.getItemsPurchased(userId);

                    model.addAttribute("currentBids", currentBids);
                    model.addAttribute("itemsSold", itemsSold);
                    model.addAttribute("itemsPurchased", itemsPurchased);
                }
            }
        }

        return "userprofile"; // Ensure this maps to /WEB-INF/jsp/userprofile.jsp
    }
}
