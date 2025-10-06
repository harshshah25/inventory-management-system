package com.capstone.controller;

import com.capstone.model.Product;
import com.capstone.model.User;
import com.capstone.dto.InventoryDTO;
import com.capstone.service.ProductService;
import com.capstone.service.SupplierService;
import com.capstone.service.InventoryService;
import com.capstone.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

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


//    // ---------------- PRODUCT MANAGEMENT ----------------
    @GetMapping("/products")
    public String viewProducts(Model model) {
        List<Product> products = productService.search(Collections.emptyMap(), 0, 100);
        model.addAttribute("products", products);
        return "admin/viewProducts";
    }
//
//    @GetMapping("/products/add")
//    public String addProductForm(Model model) {
//        model.addAttribute("product", new Product());
//        model.addAttribute("suppliers", supplierService.findAll());
//        return "addEditProduct";
//    }
//
//    @PostMapping("/products/save")
//    public String saveProduct(@ModelAttribute("product") Product product) {
//        productService.createOrUpdate(product);
//        return "redirect:/admin/products";
//    }
//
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
//    // Reports
//    
//    @GetMapping("/reports")
//    public String viewReports(Model model) {
//        model.addAttribute("reportData", inventoryService.generateReport());
//        return "reports";
//    }
//
//    // ---------------- SUPPLIER MANAGEMENT ----------------
//
//    @GetMapping("/suppliers/delete/{id}")
//    public String deleteSupplier(@PathVariable Long id) {
//        supplierService.deleteById(id);
//        return "redirect:/admin/suppliers";
//    }

    // ---------------- PROFILE SETTINGS ----------------
//    @GetMapping("/profile")
//    public String profileSettings(@PathVariable Long id, Model model) {
//        User user = userService.findById(id);
//        model.addAttribute("user", user);
//        return "admin/profileSettings";
//    }
//    @PostMapping("/profile/update")
//    public String updateProfile(@ModelAttribute("user") User user) {
//        userService.update(user);
//        return "redirect:/admin/profile/" + user.getId();
//    }
    
//    @GetMapping("/profile")
//    public String profileSettings(HttpSession session, Model model) {
//        User user = (User) session.getAttribute("user");
//        if (user == null) {
//            return "redirect:/login";
//        }
//        model.addAttribute("user", user);
//        return "admin/profileSettings";
//    }
//
//    @PostMapping("/profile/update")
//    public String updateProfile(@ModelAttribute("user") User user, HttpSession session) {
//        userService.update(user);
//        session.setAttribute("user", userService.findById(user.getId())); // refresh session data
//        return "redirect:/admin/profile";
//    }
}
