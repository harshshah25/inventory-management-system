package com.capstone.controller;



import com.capstone.model.Product;
import com.capstone.model.Supplier;
import com.capstone.service.ProductService;
import com.capstone.service.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin/products")
public class ProductRestController {

    @Autowired
    private ProductService productService;

    @Autowired
    private SupplierService supplierService;

    @PutMapping("/{id}")
    public Product updateProduct(@PathVariable Long id, @RequestBody Product updatedProduct) {
        Product existing = productService.getById(id);
        if (existing == null) {
            throw new RuntimeException("Product not found with id: " + id);
        }

        existing.setName(updatedProduct.getName());
        existing.setSku(updatedProduct.getSku());
        existing.setPrice(updatedProduct.getPrice());
        existing.setCurrentStock(updatedProduct.getCurrentStock());

        // Map supplier by name
        if (updatedProduct.getSupplier() != null && updatedProduct.getSupplier().getName() != null) {
            String supplierName = updatedProduct.getSupplier().getName();
            Supplier supplier = supplierService.getAllSuppliers().stream()
                    .filter(s -> supplierName.equalsIgnoreCase(s.getName()))
                    .findFirst()
                    .map(dto -> {
                        Supplier s = new Supplier();
                        s.setId(dto.getId());
                        s.setName(dto.getName());
                        return s;
                    })
                    .orElse(null);
            if (supplier != null) {
                existing.setSupplier(supplier);
            }
        }

        productService.createOrUpdate(existing);
        return existing;
    }
}