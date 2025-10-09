package com.capstone.controller;


import com.capstone.dto.SupplierDTO;
import com.capstone.dto.UserDTO;
import com.capstone.model.User;
import com.capstone.security.JwtTokenUtil;
import com.capstone.service.SupplierService;
import com.capstone.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.security.Principal;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

@RestController
@RequestMapping("/api/supplier")
public class SupplierProfileController {

    @Autowired
    private UserService userService;
   
    @Autowired
    private JwtTokenUtil jwtUtil;

    @Autowired
    private SupplierService supplierService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    // ================= GET SUPPLIER PROFILE =================
//    @GetMapping("/profile")
//    public ResponseEntity<UserDTO> getSupplierProfile(Principal principal) {
//        if (principal == null) {
//            return ResponseEntity.status(401).build();
//        }
//
//        User user = userService.findByUsername(principal.getName());
//        System.out.println(user);
//        if (user == null || user.getSupplier() == null) {
//            return ResponseEntity.notFound().build();
//        }
//
//        UserDTO dto = new UserDTO();
//        dto.setId(user.getId());
//        dto.setUsername(user.getUsername());
//        dto.setEmail(user.getEmail());
//        dto.setSupplierName(user.getSupplier().getCompanyName());
//        return ResponseEntity.ok(dto);
//    }
    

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

            User user = userService.findByUsernameSupplier(username);
            if (user != null && user.getSupplier() != null) {
                user.getSupplier().getCompanyName(); // triggers lazy load while session is open
            }


          UserDTO dto = new UserDTO();
          dto.setId(user.getId());
          dto.setUsername(user.getUsername());
          dto.setEmail(user.getEmail());
          dto.setSupplierName(user.getSupplier().getCompanyName());
          return ResponseEntity.ok(dto);
//            return ResponseEntity.ok(user);

        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(500).body("{\"error\":\"Server error: " + e.getMessage() + "\"}");
        }
    }
//    

    // ================= CHANGE PASSWORD =================
    @PostMapping("/change-password")
    public ResponseEntity<?> changePassword(Principal principal, @RequestBody PasswordChangeRequest request) {
        if (principal == null) {
            return ResponseEntity.status(401).body(Map.of("message", "Unauthorized"));
        }

        User user = userService.findByUsername(principal.getName());
        if (user == null) {
            return ResponseEntity.status(404).body(Map.of("message", "User not found"));
        }

        if (!passwordEncoder.matches(request.getCurrentPassword(), user.getPassword())) {
            return ResponseEntity.badRequest().body(Map.of("message", "Current password is incorrect"));
        }

        user.setPassword(passwordEncoder.encode(request.getNewPassword()));
        userService.update(user);
        return ResponseEntity.ok(Map.of("message", "Password changed successfully"));
    }

    // Helper class for password change
    static class PasswordChangeRequest {
        private String currentPassword;
        private String newPassword;

        public String getCurrentPassword() {
            return currentPassword;
        }

        public void setCurrentPassword(String currentPassword) {
            this.currentPassword = currentPassword;
        }

        public String getNewPassword() {
            return newPassword;
        }

        public void setNewPassword(String newPassword) {
            this.newPassword = newPassword;
        }
    }
}
