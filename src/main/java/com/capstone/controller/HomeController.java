package com.capstone.controller;


import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @GetMapping("/admin/home")
    public String adminHome() {
        return "admin/adminHome"; // /WEB-INF/views/admin/adminHome.jsp
    }

    @GetMapping("/supplier/home")
    public String supplierHome() {
        return "supplier/supplierHome"; // /WEB-INF/views/supplier/supplierHome.jsp
    }
}
