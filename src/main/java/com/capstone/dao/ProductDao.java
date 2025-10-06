package com.capstone.dao;

import com.capstone.model.Product;

import java.util.List;
import java.util.Map;

public interface ProductDao {
	
    Product findById(Long id);
    Product findBySku(String sku);
    void save(Product product);
    void delete(Product product);
    List<Product> search(Map<String,Object> filters, int offset, int limit);

}
