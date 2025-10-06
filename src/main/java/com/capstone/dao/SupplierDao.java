package com.capstone.dao;

import com.capstone.dto.InventoryDTO;
import com.capstone.model.Supplier;

import java.util.List;
import java.util.Map;

public interface SupplierDao {

	Supplier findById(Long id);
    void save(Supplier supplier);
    List<Supplier> findAll();
    void update(Supplier supplier);   
    void delete(Supplier supplier);   
    List<InventoryDTO> fetchInventoryForSupplier(Long supplierId, Long productId);
    List<Map<String, Object>> getSupplierPerformanceReport();


}
