package com.capstone.controller;

import com.capstone.dto.SupplierDTO;
import com.capstone.model.User;
import com.capstone.security.JwtTokenUtil;
import com.capstone.dto.InventoryDTO;
import com.capstone.dto.ProductDTO;
import com.capstone.service.SupplierService;
import com.capstone.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity; // Import ResponseEntity
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus; // Import HttpStatus

import java.util.List;

import javax.servlet.http.HttpServletRequest;


@RestController
@RequestMapping("/api")
public class SupplierController {

    @Autowired
    private SupplierService supplierService;

    @Autowired
    private UserService userService;

    @GetMapping("/suppliers")
    @PreAuthorize("hasAnyRole('ADMIN','SUPPLIER')")
    public ResponseEntity<List<SupplierDTO>> getAllSuppliers() {
        return ResponseEntity.ok(supplierService.getAllSuppliers());
    }
    
    
    
    
    @GetMapping("/suppliers/{id}")
    @PreAuthorize("hasAnyRole('ADMIN','SUPPLIER')")
    public ResponseEntity<SupplierDTO> getSupplier(@PathVariable Long id) {
        SupplierDTO supplier = supplierService.getSupplierById(id);
        if (supplier == null) {
             return new ResponseEntity<>(HttpStatus.NOT_FOUND);
        }
        return ResponseEntity.ok(supplier);
    }

    // --- Admin Management Operations ---

    @PostMapping("/admin/suppliers")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<SupplierDTO> createSupplier(@RequestBody SupplierDTO dto) {
        SupplierDTO newSupplier = supplierService.createSupplier(dto);
        // Return 201 CREATED
        return new ResponseEntity<>(newSupplier, HttpStatus.CREATED);
    }

    @PutMapping("/admin/suppliers/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<SupplierDTO> updateSupplier(@PathVariable Long id, @RequestBody SupplierDTO dto) {
        SupplierDTO updatedSupplier = supplierService.updateSupplier(id, dto);
        // Return 200 OK
        return ResponseEntity.ok(updatedSupplier);
    }

    @DeleteMapping("/admin/suppliers/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> deleteSupplier(@PathVariable Long id) {
        supplierService.deleteSupplier(id);
        // Return 204 NO CONTENT
        return ResponseEntity.noContent().build();
    }
    
 // --- Supplier Inventory Overview (for Supplier Portal) ---


    @GetMapping("/supplier/inventory")
    @PreAuthorize("hasRole('SUPPLIER')")
    public ResponseEntity<List<InventoryDTO>> getSupplierInventory(
            @RequestParam(required = false) Long productId,
            HttpServletRequest request) {

        try {
            String header = request.getHeader("Authorization");
            if (header == null || !header.startsWith("Bearer ")) {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
            }
            String token = header.replace("Bearer ", "");

            String username = JwtTokenUtil.getUsernameFromToken(token);

            // ✅ Use UserService instead
            User user = userService.findByUsername(username);
            if (user == null || user.getSupplier() == null) {
                return ResponseEntity.status(HttpStatus.FORBIDDEN).build();
            }

            Long supplierId = user.getSupplier().getId();
            List<InventoryDTO> inventory = supplierService.getInventoryBySupplier(supplierId, productId);
            return ResponseEntity.ok(inventory);

        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }


    
	@GetMapping("/{id}/products")
	public ResponseEntity<List<ProductDTO>> getProductsBySupplier(@PathVariable Long id) {
		return ResponseEntity.ok(supplierService.getProductsBySupplier(id));
	}
}





