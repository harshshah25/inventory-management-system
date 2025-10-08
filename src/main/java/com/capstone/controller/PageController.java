package com.capstone.controller;


import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

@Controller
public class PageController {

    @GetMapping("/admin/manageInventory")
    public String showAdjustInventoryPage(Model model) {
        return "admin/manageInventory"; 
    }

    @GetMapping("/admin/suppliers")
    public String suppliersPage() {
        return "admin/suppliers"; 
    }
    
 // Supplier routes
    @GetMapping("/supplier/products")
    public String supplierProductsPage() {
        return "supplier/products";
    }
    
    @GetMapping("/supplier/products/new")
    public String supplierAddProductPage() {
        return "supplier/addProduct";
    }
    
    @GetMapping("/supplier/products/{id}/edit")
    public String supplierEditProductPage(@PathVariable Long id, Model model) {
        model.addAttribute("productId", id);
        return "supplier/editProduct";
    }
    
    @GetMapping("/supplier/inventory")
    public String supplierInventoryPage() {
        return "supplier/inventory";
    }
    
    @GetMapping("/supplier/profile")
    public String supplierProfilePage() {
        return "supplier/profile";
    }
    @GetMapping("/logout")
    public String logout(HttpServletRequest request) {
        HttpSession session = request.getSession(false); // get session if exists
        if (session != null) {
            session.invalidate(); // invalidate session
        }
        return "redirect:/login"; // redirect to login page
    }
}
