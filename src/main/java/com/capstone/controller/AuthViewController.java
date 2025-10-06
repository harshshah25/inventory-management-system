//package com.capstone.controller;
//
//import com.capstone.model.User;
//import com.capstone.service.UserService;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.security.crypto.password.PasswordEncoder;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.*;
//
//@Controller
//public class AuthViewController {
//
//    @Autowired private UserService userService;
//    @Autowired private PasswordEncoder passwordEncoder;
//
//    @GetMapping("/login-admin")
//    public String adminLoginPage() {
//        return "auth/login-admin";
//    }
//
//    @GetMapping("/login-supplier")
//    public String supplierLoginPage() {
//        return "auth/login-supplier";
//    }
//
//    @GetMapping("/register-admin")
//    public String adminRegisterPage() {
//        return "auth/register-admin";
//    }
//
//    @GetMapping("/register-supplier")
//    public String supplierRegisterPage() {
//        return "auth/register-supplier";
//    }
//
//    // Handle Register (both)
//    @PostMapping("/do-register")
//    public String registerUser(@RequestParam String username,
//                               @RequestParam String password,
//                               @RequestParam String role,
//                               Model model) {
//        User u = new User();
//        u.setUsername(username);
//        u.setPassword(passwordEncoder.encode(password));
//        u.setRole(role);
//        u.setEnabled(true);
//
//        userService.create(u);
//        model.addAttribute("msg", "User registered successfully. Please login.");
//        return "index"; // after register, go to home
//    }
//
//    // Handle Login (basic, without JWT here for UI testing)
//    @PostMapping("/do-login")
//    public String loginUser(@RequestParam String username,
//                            @RequestParam String password,
//                            Model model) {
//        User u = userService.findByUsername(username);
//        if(u != null && passwordEncoder.matches(password, u.getPassword()) && u.isEnabled()) {
//            model.addAttribute("msg", "Welcome " + u.getRole() + " " + username + "!");
//            return "index";
//        } else {
//            model.addAttribute("error", "Invalid username/password");
//            return "index";
//        }
//    }
//}


package com.capstone.controller;

import com.capstone.model.User;
import com.capstone.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AuthViewController {

    @Autowired private UserService userService;
    @Autowired private PasswordEncoder passwordEncoder;

    // Login page (choose role)
    @GetMapping("/login")
    public String loginPage() {
        return "auth/login";  // /WEB-INF/views/auth/login.jsp
    }

    // Register page (choose role)
    @GetMapping("/register")
    public String registerPage() {
        return "auth/register"; // /WEB-INF/views/auth/register.jsp
    }

    // Handle Register
    @PostMapping("/register")
    public String registerUser(@RequestParam String username,
                               @RequestParam String password,
                               @RequestParam String role,
                               @RequestParam(required = false) String email,
                               @RequestParam(required = false) String firstName,
                               @RequestParam(required = false) String lastName,
                               Model model) {
        User u = new User();
        u.setUsername(username);
        u.setPassword(passwordEncoder.encode(password));
        u.setRole(role);
        u.setEnabled(true);
        if(email != null) u.setEmail(email);

        userService.create(u);
        model.addAttribute("msg", "User registered successfully. Please login.");
        return "auth/login";
    }

    // Handle Login
    @PostMapping("/login")
    public String loginUser(@RequestParam String username,
                            @RequestParam String password,
                            Model model) {
        User u = userService.findByUsername(username);
        if(u != null && passwordEncoder.matches(password, u.getPassword()) && u.isEnabled()) {
        	
//          model.addAttribute("msg", "Welcome " + u.getRole() + " " + username + "!");
        	if("ADMIN".equals(u.getRole())) return "admin/adminHome";
            else return "supplier/supplierHome";	
        } else {
            model.addAttribute("error", "Invalid username/password");
            return "auth/login";
        }
    }
}
