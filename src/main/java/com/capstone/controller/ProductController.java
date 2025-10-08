//package com.capstone.controller;
//
//
//import com.capstone.dto.*;
//import com.capstone.model.Product;
//import com.capstone.model.Supplier;
//import com.capstone.service.ProductService;
//import com.capstone.service.SupplierService;
//import com.capstone.service.UserService;
//
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.security.access.prepost.PreAuthorize;
//import org.springframework.security.core.Authentication;
//import org.springframework.web.bind.annotation.*;
//import java.util.*;
//
//@RestController
//@RequestMapping("/api")
//public class ProductController {
//    @Autowired private ProductService productService;
//    @Autowired private SupplierService supplierService;
//    @Autowired private UserService userService;
//
//    @GetMapping("/products")
//    public List<Product> search(@RequestParam Map<String,String> params){
//        Map<String,Object> filters = new HashMap<>();
//        if(params.containsKey("name")) filters.put("name", params.get("name"));
//        if(params.containsKey("sku")) filters.put("sku", params.get("sku"));
//        if(params.containsKey("supplierId")) filters.put("supplierId", Long.valueOf(params.get("supplierId")));
//        if(params.containsKey("minPrice")) filters.put("minPrice", Double.valueOf(params.get("minPrice")));
//        if(params.containsKey("maxPrice")) filters.put("maxPrice", Double.valueOf(params.get("maxPrice")));
//        if(params.containsKey("minStock")) filters.put("minStock", Integer.valueOf(params.get("minStock")));
//        if(params.containsKey("maxStock")) filters.put("maxStock", Integer.valueOf(params.get("maxStock")));
//        int offset = params.containsKey("offset") ? Integer.parseInt(params.get("offset")) : 0;
//        int limit = params.containsKey("limit") ? Integer.parseInt(params.get("limit")) : 50;
//        return productService.search(filters, offset, limit);
//    }
//
//    @GetMapping("/products/{id}")
//    public Product get(@PathVariable Long id){ return productService.getById(id); }
//
//    @PostMapping("/supplier/products")
//    @PreAuthorize("hasRole('SUPPLIER')")
//    public Product createBySupplier(@RequestBody ProductDTO dto, Authentication auth){
//        // get supplier from logged in user
//        String username = auth.getName();
//        com.capstone.model.User u = userService.findByUsername(username);
//        Supplier s = u.getSupplier();
//        Product p = new Product();
//        p.setName(dto.getName());
//        p.setSku(dto.getSku());
//        p.setDescription(dto.getDescription());
//        p.setPrice(dto.getPrice());
//        p.setCurrentStock(dto.getCurrentStock() == null ? 0 : dto.getCurrentStock());
//        p.setSupplier(s);
//        productService.createOrUpdate(p);
//        return p;
//    }
//
//    @PutMapping("/supplier/products/{id}")
//    @PreAuthorize("hasRole('SUPPLIER')")
//    public Product updateBySupplier(@PathVariable Long id, @RequestBody ProductDTO dto, Authentication auth){
//        Product p = productService.getById(id);
//        if(p == null) throw new RuntimeException("Not found");
//        String username = auth.getName();
//        com.capstone.model.User u = userService.findByUsername(username);
//        if(!p.getSupplier().getId().equals(u.getSupplier().getId())){
//            throw new RuntimeException("Forbidden: not your product");
//        }
//        p.setName(dto.getName());
//        p.setDescription(dto.getDescription());
//        p.setPrice(dto.getPrice());
//        // do not allow supplier to set currentStock directly (admin controls stock) — optional policy
//        productService.createOrUpdate(p);
//        return p;
//    }
//
//    @PutMapping("/admin/products/{id}")
//    @PreAuthorize("hasRole('ADMIN')")
//    public Product updateByAdmin(@PathVariable Long id, @RequestBody ProductDTO dto){
//        Product p = productService.getById(id);
//        if(p == null) throw new RuntimeException("Not found");
//        p.setName(dto.getName());
//        p.setDescription(dto.getDescription());
//        p.setPrice(dto.getPrice());
//        if(dto.getCurrentStock() != null) p.setCurrentStock(dto.getCurrentStock());
//        productService.createOrUpdate(p);
//        return p;
//    }
//
//    @DeleteMapping("/admin/products/{id}")
//    @PreAuthorize("hasRole('ADMIN')")
//    public String delete(@PathVariable Long id){
//        productService.delete(id);
//        return "deleted";
//    }
//}


package com.capstone.controller;

import com.capstone.dto.ProductDTO;
import com.capstone.dto.SupplierDTO;
import com.capstone.model.Product;
import com.capstone.model.Supplier;
import com.capstone.service.ProductService;
import com.capstone.service.SupplierService;
import com.capstone.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api")
public class ProductController {

    @Autowired private ProductService productService;
    @Autowired private SupplierService supplierService;
    @Autowired private UserService userService;

    // -------------------------
    // GET /api/products (Search + Pagination)
    // -------------------------
    @GetMapping("/products")
    public List<Product> search(@RequestParam Map<String,String> params){
        Map<String,Object> filters = new HashMap<>();

        if(params.containsKey("name")) filters.put("name", params.get("name"));
        if(params.containsKey("sku")) filters.put("sku", params.get("sku"));
        if(params.containsKey("supplierId")) filters.put("supplierId", Long.valueOf(params.get("supplierId")));
        if(params.containsKey("minPrice")) filters.put("minPrice", Double.valueOf(params.get("minPrice")));
        if(params.containsKey("maxPrice")) filters.put("maxPrice", Double.valueOf(params.get("maxPrice")));
        if(params.containsKey("minStock")) filters.put("minStock", Integer.valueOf(params.get("minStock")));
        if(params.containsKey("maxStock")) filters.put("maxStock", Integer.valueOf(params.get("maxStock")));

        int offset = params.containsKey("offset") ? Integer.parseInt(params.get("offset")) : 0;
        int limit = params.containsKey("limit") ? Integer.parseInt(params.get("limit")) : 50;

        return productService.search(filters, offset, limit);
    }

    // -------------------------
    // GET /api/products/{id}
    // -------------------------
    @GetMapping("/products/{id}")
    public Product get(@PathVariable Long id) {
        return productService.getById(id);
    }

    // -------------------------
    // POST /api/products (Admin Only)
    // -------------------------
    @PostMapping("/products")
    @PreAuthorize("hasRole('ADMIN')")
    public Product create(@RequestBody ProductDTO dto) {
        Product p = new Product();
        p.setName(dto.getName());
        p.setSku(dto.getSku());
        p.setDescription(dto.getDescription());
        p.setPrice(dto.getPrice());
        p.setCurrentStock(dto.getCurrentStock() == null ? 0 : dto.getCurrentStock());

        // optional supplier mapping
//        if(dto.getSupplierId() != null) {
//            Supplier s = supplierService.getById(dto.getSupplierId());
//            if(s != null) p.setSupplier(s);
//        }
        
        if (dto.getSupplierId() != null) {
            SupplierDTO supplierDTO = supplierService.getSupplierById(dto.getSupplierId());
            if (supplierDTO != null) {
                Supplier s = new Supplier();
                s.setId(supplierDTO.getId());
                s.setName(supplierDTO.getName());
                s.setEmail(supplierDTO.getEmail());
                s.setAddress(supplierDTO.getAddress());
                s.setCompanyName(supplierDTO.getCompanyName());
                s.setContactInfo(supplierDTO.getContactInfo());
                // map other fields if needed
                p.setSupplier(s);
            }
        }

        productService.createOrUpdate(p);
        return p;
    }

//    // -------------------------
//    // POST /api/supplier/products (Supplier creates)
//    // -------------------------
//    @PostMapping("/supplier/products")
//    @PreAuthorize("hasRole('SUPPLIER')")
//    public Product createBySupplier(@RequestBody ProductDTO dto, Authentication auth) {
//        String username = auth.getName();
//        com.capstone.model.User u = userService.findByUsername(username);
//        if (u.getSupplier() == null) {
//            throw new RuntimeException("You are not assigned to a supplier. Contact admin.");
//        }
//        
//        Supplier s = u.getSupplier();
//        
//        Product existing = productService.getBySku(dto.getSku());
//        if (existing != null) {
//            throw new RuntimeException("SKU already exists. Choose a different SKU.");
//        }
//
//        Product p = new Product();
//        p.setName(dto.getName());
//        p.setSku(dto.getSku());
//        p.setDescription(dto.getDescription());
//        p.setPrice(dto.getPrice());
//        p.setCurrentStock(0); // supplier cannot set stock directly
//        p.setSupplier(s);
//
//        productService.createOrUpdate(p);
//        return p;
//    }

    // -------------------------
    // PUT /api/supplier/products/{id} (Supplier updates own product)
    // -------------------------
    @PutMapping("/supplier/products/{id}")
    @PreAuthorize("hasRole('SUPPLIER')")
    public Product updateBySupplier(@PathVariable Long id, @RequestBody ProductDTO dto, Authentication auth) {
        Product p = productService.getById(id);
        if(p == null) throw new RuntimeException("Product not found");

        String username = auth.getName();
        com.capstone.model.User u = userService.findByUsername(username);
        if(!p.getSupplier().getId().equals(u.getSupplier().getId())) {
            throw new RuntimeException("Forbidden: not your product");
        }

        p.setName(dto.getName());
        p.setDescription(dto.getDescription());
        p.setPrice(dto.getPrice());
        productService.createOrUpdate(p);
        return p;
    }

    // -------------------------
    // PUT /api/admin/products/{id} (Admin updates any product)
    // -------------------------
//    @PutMapping("/admin/products/{id}")
//    @PreAuthorize("hasRole('ADMIN')")
//    public Product updateByAdmin(@PathVariable Long id, @RequestBody ProductDTO dto) {
//        Product p = productService.getById(id);
//        if(p == null) throw new RuntimeException("Product not found");
//
//        p.setName(dto.getName());
//        p.setDescription(dto.getDescription());
//        p.setPrice(dto.getPrice());
//        if(dto.getCurrentStock() != null) p.setCurrentStock(dto.getCurrentStock());
//        productService.createOrUpdate(p);
//        return p;
//    }

    // -------------------------
    // DELETE /api/admin/products/{id} (Admin deletes)
    // -------------------------
    @DeleteMapping("/admin/products/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public String delete(@PathVariable Long id) {
        productService.delete(id);
        return "deleted";
    }
}

