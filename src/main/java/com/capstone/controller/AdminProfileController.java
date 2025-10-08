package com.capstone.controller;

import com.capstone.model.User;
import com.capstone.service.UserService;
import com.capstone.security.JwtTokenUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin")
public class AdminProfileController {

    @Autowired
    private UserService userService;

    @Autowired
    private JwtTokenUtil jwtUtil;

    @GetMapping("/profile")
    public ResponseEntity<?> getProfile(@RequestHeader("Authorization") String authHeader) {
        try {
            if (authHeader == null || !authHeader.startsWith("Bearer ")) {
                return ResponseEntity.status(401).body("{\"error\":\"Missing or invalid Authorization header\"}");
            }

            String token = authHeader.substring(7);
            String username = jwtUtil.getUsernameFromToken(token);

            if (username == null) {
                return ResponseEntity.status(401).body("{\"error\":\"Invalid token\"}");
            }

            User user = userService.findByUsername(username);
            if (user == null) {
                return ResponseEntity.status(404).body("{\"error\":\"User not found\"}");
            }

            return ResponseEntity.ok(user);

        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(500).body("{\"error\":\"Server error: " + e.getMessage() + "\"}");
        }
    }
}
