//package com.capstone.controller;
//
//import com.capstone.dto.LoginRequest;
//import com.capstone.dto.LoginResponse;
//import com.capstone.model.User;
//import com.capstone.service.UserService;
//import com.capstone.security.JwtTokenUtil;
//
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.http.ResponseEntity;
//import org.springframework.security.crypto.password.PasswordEncoder;
//import org.springframework.web.bind.annotation.*;
//
//@RestController
//@RequestMapping("/api/auth")
//public class AuthController {
//	@Autowired
//	private UserService userService;
//	@Autowired
//	private JwtTokenUtil jwtTokenUtil;
//	@Autowired
//	private PasswordEncoder passwordEncoder;
//
//	@PostMapping("/login")
//	public ResponseEntity<LoginResponse> login(@RequestBody LoginRequest req) {
//		User u = userService.findByUsername(req.getUsername());
//		if (u == null || !passwordEncoder.matches(req.getPassword(), u.getPassword()) || !u.isEnabled()) {
//            return ResponseEntity.status(401).build();
//		}
//		String token = jwtTokenUtil.generateToken(u.getUsername(), u.getRole());
//        
//		LoginResponse resp = new LoginResponse(token, u.getRole());
//		return ResponseEntity.ok(resp);
//		
//        //return new LoginResponse(token);
//	}
//
//	@PostMapping("/register")
//	public String register(@RequestBody User user) {
//		user.setPassword(passwordEncoder.encode(user.getPassword()));
//		userService.create(user);
//		return "ok";
//	}
//}



package com.capstone.controller;

import com.capstone.dto.LoginRequest;
import com.capstone.dto.LoginResponse;
import com.capstone.model.User;
import com.capstone.service.UserService;
import com.capstone.security.JwtTokenUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;


@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired private UserService userService;
    @Autowired private JwtTokenUtil jwtTokenUtil;
    @Autowired private PasswordEncoder passwordEncoder;

    // POST /api/auth/login  -> returns { token, role }
    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(@RequestBody LoginRequest req, HttpSession session) {
        User u = userService.findByUsername(req.getUsername());
        if (u == null || !passwordEncoder.matches(req.getPassword(), u.getPassword()) || !u.isEnabled()) {
            return ResponseEntity.status(401).build();
        }
        String token = jwtTokenUtil.generateToken(u.getUsername(), u.getRole());
        LoginResponse resp = new LoginResponse(token, u.getRole());
        
        session.setAttribute("role", u.getRole());
        session.setAttribute("username", u.getUsername());

        
        return ResponseEntity.ok(resp);
    }
    

    // POST /api/auth/register (kept simple for seeding)
    @PostMapping("/register")
    public ResponseEntity<String> register(@RequestBody User user) {
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        userService.create(user);
        return ResponseEntity.ok("ok");
    }
}