//package com.capstone.controller;
//
//
//import com.capstone.dto.ProductDTO;
//import com.capstone.dto.SupplierDTO;
//import com.capstone.model.Supplier;
//import com.capstone.service.SupplierService;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.security.access.prepost.PreAuthorize;
//import org.springframework.http.ResponseEntity;
//import org.springframework.web.bind.annotation.*;
//
//import java.util.List;
//
//@RestController
//@RequestMapping("/api/suppliers")
//public class SupplierController {
//
//    private final SupplierService supplierService;
//
//    @Autowired
//    public SupplierController(SupplierService supplierService) {
//        this.supplierService = supplierService;
//    }
//
//    @GetMapping
//    public ResponseEntity<List<SupplierDTO>> getAllSuppliers() {
//        return ResponseEntity.ok(supplierService.getAllSuppliers());
//    }
//
//    @GetMapping("/{id}")
//    public ResponseEntity<SupplierDTO> getSupplierById(@PathVariable Long id) {
//        return ResponseEntity.ok(supplierService.getSupplierById(id));
//    }
//
//    @PostMapping
//    public ResponseEntity<SupplierDTO> createSupplier(@RequestBody SupplierDTO supplierDTO) {
//        return ResponseEntity.ok(supplierService.createSupplier(supplierDTO));
//    }
//
//    @PutMapping("/{id}")
//    public ResponseEntity<SupplierDTO> updateSupplier(@PathVariable Long id, @RequestBody SupplierDTO supplierDTO) {
//        return ResponseEntity.ok(supplierService.updateSupplier(id, supplierDTO));
//    }
//
//    @DeleteMapping("/{id}")
//    public ResponseEntity<Void> deleteSupplier(@PathVariable Long id) {
//        supplierService.deleteSupplier(id);
//        return ResponseEntity.noContent().build();
//    }
//
//    @GetMapping("/{id}/products")
//    public ResponseEntity<List<ProductDTO>> getProductsBySupplier(@PathVariable Long id) {
//        return ResponseEntity.ok(supplierService.getProductsBySupplier(id));
//    }
//}



package com.capstone.controller;

import com.capstone.dto.SupplierDTO;
import com.capstone.dto.InventoryDTO;
import com.capstone.dto.ProductDTO;
import com.capstone.service.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity; // Import ResponseEntity
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus; // Import HttpStatus

import java.util.List;


@RestController
@RequestMapping("/api")
public class SupplierController {

    @Autowired
    private SupplierService supplierService;

    // --- Public/General Read Access (Used by ADMIN or SUPPLIER to view all or self) ---

    @GetMapping("/suppliers")
    @PreAuthorize("hasAnyRole('ADMIN','SUPPLIER')")
    public ResponseEntity<List<SupplierDTO>> getAllSuppliers() {
        // Return 200 OK
        return ResponseEntity.ok(supplierService.getAllSuppliers());
    }
    
    
    
    
    @GetMapping("/suppliers/{id}")
    @PreAuthorize("hasAnyRole('ADMIN','SUPPLIER')")
    public ResponseEntity<SupplierDTO> getSupplier(@PathVariable Long id) {
        // Assuming service throws exception or returns null if not found, 
        // which would be handled by a global exception handler.
        // For simplicity, we directly return the service result with 200 OK.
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
    public ResponseEntity<List<InventoryDTO>> getSupplierInventory(@RequestParam(required = false) Long productId) {
        Long supplierId = 1L; // later replace with session-based supplierId
        return ResponseEntity.ok(supplierService.getInventoryBySupplier(supplierId, productId));
    }

    
	@GetMapping("/{id}/products")
	public ResponseEntity<List<ProductDTO>> getProductsBySupplier(@PathVariable Long id) {
		return ResponseEntity.ok(supplierService.getProductsBySupplier(id));
	}
}