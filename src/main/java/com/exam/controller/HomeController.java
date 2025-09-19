package com.exam.controller;

import com.exam.entity.User;
import com.exam.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController {
    
    @Autowired
    private UserService userService;
    
    @RequestMapping("/")
    public String home() {
        return "index";
    }
    
    @RequestMapping("/login")
    public String loginPage() {
        return "login";
    }
    
    @PostMapping("/login")
    public String login(@RequestParam String username, 
                       @RequestParam String password, 
                       HttpSession session, 
                       Model model) {
        
        User user = userService.authenticateUser(username, password);
        
        if (user != null) {
            session.setAttribute("user", user);
            
            if ("INSTRUCTOR".equals(user.getRole())) {
                return "redirect:/instructor/dashboard";
            } else if ("STUDENT".equals(user.getRole())) {
                return "redirect:/student/dashboard";
            }
        }
        
        model.addAttribute("error", "Invalid username or password");
        return "login";
    }
    
    @RequestMapping("/register")
    public String registerPage() {
        return "register";
    }
    
    @PostMapping("/register")
    public String register(@RequestParam String username,
                          @RequestParam String password,
                          @RequestParam String email,
                          @RequestParam String fullName,
                          @RequestParam String role,
                          Model model) {
        
        if (userService.isUsernameExists(username)) {
            model.addAttribute("error", "Username already exists");
            return "register";
        }
        
        User user = new User(username, password, email, role, fullName);
        userService.registerUser(user);
        
        model.addAttribute("success", "Registration successful! Please login.");
        return "login";
    }
    
    @RequestMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}