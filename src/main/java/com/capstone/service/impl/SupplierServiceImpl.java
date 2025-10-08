package com.capstone.service.impl;

import com.capstone.dao.SupplierDao;
import com.capstone.dto.InventoryDTO;
import com.capstone.dto.ProductDTO;
import com.capstone.dto.SupplierDTO;
import com.capstone.exception.ResourceNotFoundException;
import com.capstone.model.Product;
import com.capstone.model.Supplier;
import com.capstone.service.SupplierService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;



@Service
@Transactional
public class SupplierServiceImpl implements SupplierService {

    private final SupplierDao supplierDao; //final
    
    @Autowired
    public SupplierServiceImpl(SupplierDao supplierDao) {
        this.supplierDao = supplierDao;
    }

    @Override
    public List<SupplierDTO> getAllSuppliers() {
        return supplierDao.findAll().stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    @Override
    public SupplierDTO getSupplierById(Long id) {
        Supplier supplier = supplierDao.findById(id);
        if (supplier == null) {
            throw new ResourceNotFoundException("Supplier not found with id: " + id);
        }
        return convertToDTO(supplier);
    }
    
    @Override
    public List<InventoryDTO> getInventoryBySupplier(Long supplierId, Long productId) {
        return supplierDao.fetchInventoryForSupplier(supplierId, productId);
    }
    
    


    @Override
    public SupplierDTO createSupplier(SupplierDTO supplierDTO) {
        Supplier supplier = new Supplier();
        supplier.setName(supplierDTO.getName());
        supplier.setEmail(supplierDTO.getEmail());
        supplier.setAddress(supplierDTO.getAddress());
        supplier.setCompanyName(supplierDTO.getCompanyName());
        supplier.setContactInfo(supplierDTO.getContactInfo());
        supplier.setPhone(supplierDTO.getPhone());
        supplierDao.save(supplier);
        return convertToDTO(supplier);
    }

    @Override
    public SupplierDTO updateSupplier(Long id, SupplierDTO supplierDTO) {
        Supplier supplier = supplierDao.findById(id);
        if (supplier == null) {
            throw new ResourceNotFoundException("Supplier not found with id: " + id);
        }
        supplier.setName(supplierDTO.getName());
        supplier.setEmail(supplierDTO.getEmail());
        supplier.setAddress(supplierDTO.getAddress());
        supplier.setCompanyName(supplierDTO.getCompanyName());
        supplier.setContactInfo(supplierDTO.getContactInfo());
        supplier.setPhone(supplierDTO.getPhone());
        supplierDao.update(supplier);
        return convertToDTO(supplier);
    }

    @Override
    public void deleteSupplier(Long id) {
        Supplier supplier = supplierDao.findById(id);
        if (supplier == null) {
            throw new ResourceNotFoundException("Supplier not found with id: " + id);
        }
        supplierDao.delete(supplier);
    }

    @Override
    public List<ProductDTO> getProductsBySupplier(Long supplierId) {
        Supplier supplier = supplierDao.findById(supplierId);
        if (supplier == null) {
            throw new ResourceNotFoundException("Supplier not found with id: " + supplierId);
        }
        return supplier.getProducts().stream()
                .map(this::convertProductToDTO)
                .collect(Collectors.toList());
    }

    // ========== Helper Converters ==========

    private SupplierDTO convertToDTO(Supplier supplier) {
        SupplierDTO dto = new SupplierDTO();
        dto.setId(supplier.getId());
        dto.setName(supplier.getName());
        dto.setEmail(supplier.getEmail());
        dto.setAddress(supplier.getAddress());
        dto.setCompanyName(supplier.getCompanyName());
        dto.setContactInfo(supplier.getContactInfo());
        dto.setPhone(supplier.getPhone());
        return dto;
    }

    private ProductDTO convertProductToDTO(Product product) {
        ProductDTO dto = new ProductDTO();
        dto.setId(product.getId());
        dto.setName(product.getName());
        dto.setSku(product.getSku());
        dto.setDescription(product.getDescription());
        dto.setPrice(product.getPrice());
        dto.setCurrentStock(product.getCurrentStock());
        if (product.getSupplier() != null) {
            dto.setSupplierId(product.getSupplier().getId());
        }
        return dto;
    }
}