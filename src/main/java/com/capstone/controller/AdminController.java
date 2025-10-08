package com.capstone.controller;

import com.capstone.model.Product;
import com.capstone.model.User;
import com.capstone.security.JwtTokenUtil;
import com.capstone.dto.InventoryDTO;
import com.capstone.service.ProductService;
import com.capstone.service.SupplierService;
import com.capstone.service.InventoryService;
import com.capstone.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private ProductService productService;

    @Autowired
    private SupplierService supplierService;

    @Autowired
    private InventoryService inventoryService;

    @Autowired
    private UserService userService;


    @GetMapping("/products")
    public String viewProducts(Model model) {
        List<Product> products = productService.search(Collections.emptyMap(), 0, 100);
        model.addAttribute("products", products);
        return "admin/viewProducts";
    }
    
    @GetMapping("/profile")
    public String profileSettings(HttpSession session, Model model) {
        String username = (String) session.getAttribute("username");

        if (username == null) {
            return "redirect:/login";
        }

        User user = userService.findByUsername(username);
        model.addAttribute("user", user);

        return "admin/adminProfile";
    }
    
//    @GetMapping("/products/edit/{id}")
//    public String editProduct(@PathVariable Long id, Model model) {
//        Product product = productService.getById(id);
//        model.addAttribute("product", product);
//        model.addAttribute("suppliers", supplierService.findAll());
//        return "addEditProduct";
//    }
//
//    @GetMapping("/products/delete/{id}")
//    public String deleteProduct(@PathVariable Long id) {
//        productService.delete(id);
//        return "redirect:/admin/products";
//    }
//    

}




















