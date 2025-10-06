//package com.capstone.service;
//
//
//import com.capstone.dto.ProductDTO;
//import com.capstone.dto.SupplierDTO;
//
//import java.util.List;
//
//public interface SupplierService {
//
//    List<SupplierDTO> getAllSuppliers();
//
//    SupplierDTO getSupplierById(Long id);
//
//    SupplierDTO createSupplier(SupplierDTO supplierDTO);
//
//    SupplierDTO updateSupplier(Long id, SupplierDTO supplierDTO);
//
//    void deleteSupplier(Long id);
//
//    List<ProductDTO> getProductsBySupplier(Long supplierId);
//}


package com.capstone.service;

import com.capstone.dto.InventoryDTO;
import com.capstone.dto.ProductDTO;
import com.capstone.dto.SupplierDTO;

import java.util.List;

public interface SupplierService {

    List<SupplierDTO> getAllSuppliers();

    SupplierDTO getSupplierById(Long id);

    SupplierDTO createSupplier(SupplierDTO supplierDTO);

    SupplierDTO updateSupplier(Long id, SupplierDTO supplierDTO);

    void deleteSupplier(Long id);

    List<ProductDTO> getProductsBySupplier(Long supplierId);
    
    List<InventoryDTO> getInventoryBySupplier(Long supplierId, Long productId);
    

}
