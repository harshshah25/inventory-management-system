package com.capstone.controller;

import com.capstone.dto.ProductDTO;
import com.capstone.model.Product;
import com.capstone.model.Supplier;
import com.capstone.model.User;
import com.capstone.security.JwtTokenUtil;
import com.capstone.service.ProductService;
import com.capstone.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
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
    public List<Product> getMyProducts(HttpServletRequest request) {
        // Extract token and get username
        String token = request.getHeader("Authorization").replace("Bearer ", "");
        String username = JwtTokenUtil.getUsernameFromToken(token);
        
        User user = userService.findByUsername(username);
        
        if (user == null || user.getSupplier() == null) {
            throw new RuntimeException("Supplier not found for user");
        }
        
        Long supplierId = user.getSupplier().getId();
        
        Map<String, Object> filters = new HashMap<>();
        filters.put("supplierId", supplierId);
        
        return productService.search(filters, 0, 1000);
    }
    
    @PostMapping("/products/new")
    @PreAuthorize("hasRole('SUPPLIER')")
    public ResponseEntity<?> addProduct(@RequestBody ProductDTO productDTO, HttpServletRequest request) {
        try {
            // Extract token and get username
            String token = request.getHeader("Authorization").replace("Bearer ", "");
            String username = JwtTokenUtil.getUsernameFromToken(token);
            
            User user = userService.findByUsername(username);
            
            if (user == null || user.getSupplier() == null) {
                return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("message", "Supplier not found for user"));
            }
            
            Supplier supplier = user.getSupplier();
            
            // Check if SKU already exists
            Product existingProduct = productService.getBySku(productDTO.getSku());
            if (existingProduct != null) {
                return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(Map.of("message", "Product with SKU '" + productDTO.getSku() + "' already exists"));
            }
            
            // Create new product
            Product product = new Product();
            product.setName(productDTO.getName());
            product.setSku(productDTO.getSku());
            product.setDescription(productDTO.getDescription());
            product.setPrice(productDTO.getPrice());
            product.setCurrentStock(productDTO.getCurrentStock() != null ? productDTO.getCurrentStock() : 0);
            product.setSupplier(supplier);
            
            productService.createOrUpdate(product);
            
            String supplierName = product.getSupplier().getName();
            Long supplierId = product.getSupplier().getId();

            
            ProductDTO responseDTO = convertToDTO(product, supplierId, supplierName);
            
            return ResponseEntity.status(HttpStatus.CREATED).body(responseDTO);
            
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(Map.of("message", "Error creating product: " + e.getMessage()));
        }
    }
    
    @PutMapping("/products/new/{id}")
    @PreAuthorize("hasRole('SUPPLIER')")
    public ResponseEntity<?> updateProduct(@PathVariable Long id, 
                                          @RequestBody ProductDTO productDTO, 
                                          HttpServletRequest request) {
        try {
            // Extract token and get username
            String token = request.getHeader("Authorization").replace("Bearer ", "");
            String username = JwtTokenUtil.getUsernameFromToken(token);
            
            User user = userService.findByUsername(username);
            
            if (user == null || user.getSupplier() == null) {
                return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("message", "Supplier not found for user"));
            }
            
            Product existingProduct = productService.getById(id);
            if (existingProduct == null) {
                return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("message", "Product not found"));
            }
            
            // Verify the product belongs to this supplier
            if (!existingProduct.getSupplier().getId().equals(user.getSupplier().getId())) {
                return ResponseEntity.status(HttpStatus.FORBIDDEN)
                    .body(Map.of("message", "You can only update your own products"));
            }
            
            // Check if SKU is being changed and if new SKU already exists
            if (!existingProduct.getSku().equals(productDTO.getSku())) {
                Product skuCheck = productService.getBySku(productDTO.getSku());
                if (skuCheck != null && !skuCheck.getId().equals(id)) {
                    return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                        .body(Map.of("message", "Product with SKU '" + productDTO.getSku() + "' already exists"));
                }
            }
            
            // Update product
            existingProduct.setName(productDTO.getName());
            existingProduct.setSku(productDTO.getSku());
            existingProduct.setDescription(productDTO.getDescription());
            existingProduct.setPrice(productDTO.getPrice());
            existingProduct.setCurrentStock(productDTO.getCurrentStock() != null ? productDTO.getCurrentStock() : 0);
            
            productService.createOrUpdate(existingProduct);
            String supplierName = existingProduct.getSupplier().getName();
            Long supplierId = existingProduct.getSupplier().getId();

            ProductDTO responseDTO = convertToDTO(existingProduct, supplierId, supplierName);
            
            return ResponseEntity.ok(responseDTO);
            
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(Map.of("message", "Error updating product: " + e.getMessage()));
        }
    }
    
    private ProductDTO convertToDTO(Product product, Long supplierId, String supplierName) {
        ProductDTO dto = new ProductDTO();
        dto.setId(product.getId());
        dto.setName(product.getName());
        dto.setSku(product.getSku());
        dto.setDescription(product.getDescription());
        dto.setPrice(product.getPrice());
        dto.setCurrentStock(product.getCurrentStock());
        dto.setSupplierId(product.getSupplier().getId());
        dto.setSupplierName(product.getSupplier().getName());
        dto.setVersion(product.getVersion());
        dto.setCreatedAt(product.getCreatedAt());
        return dto;
    }
}