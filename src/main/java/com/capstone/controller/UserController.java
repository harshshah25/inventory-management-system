package com.capstone.controller;


import com.capstone.model.User;
import com.capstone.security.JwtTokenUtil;
import com.capstone.service.UserService;
import com.capstone.dto.PasswordChangeDTO;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/user")
public class UserController {

    @Autowired
    private UserService userService;
    
    @Autowired
    private PasswordEncoder passwordEncoder;


    @GetMapping("/current")
    public User getCurrentUser( HttpServletRequest request) {
    	
		String token = request.getHeader("Authorization").replace("Bearer ", "");
		String username = JwtTokenUtil.getUsernameFromToken(token);

//        if (auth == null || auth.getName() == null) {
//            throw new RuntimeException("User not authenticated");
//        }
        return userService.findByUsername(username);
    }
    
    @PostMapping("/change-password")
    public String changePassword(@RequestBody PasswordChangeDTO dto, Authentication auth) {
        String username = auth.getName();
        User user = userService.findByUsername(username);
        
        if (user == null) {
            throw new RuntimeException("User not found");
        }
        
        if (!passwordEncoder.matches(dto.getCurrentPassword(), user.getPassword())) {
            throw new RuntimeException("Current password is incorrect");
        }
        
        user.setPassword(passwordEncoder.encode(dto.getNewPassword()));
        userService.update(user);
        
        return "Password changed successfully";
    }
}