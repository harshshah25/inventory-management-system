package com.capstone.controller;


import com.capstone.dto.ProductDTO;
import com.capstone.model.Product;
import com.capstone.model.User;
import com.capstone.service.ProductService;
import com.capstone.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/supplier")
public class SupplierProductController {

    @Autowired
    private ProductService productService;
    
    @Autowired
    private UserService userService;

    @GetMapping("/products")
    @PreAuthorize("hasRole('SUPPLIER')")
    public List<Product> getMyProducts(Authentication auth) {
        String username = auth.getName();
        com.capstone.model.User user = userService.findByUsername(username);
        
        if (user == null || user.getSupplier() == null) {
            throw new RuntimeException("Supplier not found for user");
        }
        
        Long supplierId = user.getSupplier().getId();
        
        // Search products by supplier ID
        Map<String, Object> filters = new HashMap<>();
        filters.put("supplierId", supplierId);
        
        return productService.search(filters, 0, 1000);
    }
    
}