package com.capstone.service;

import com.capstone.model.Product;

import java.util.List;
import java.util.Map;

public interface ProductService {

	Product getById(Long id);

	Product getBySku(String sku);

	void createOrUpdate(Product product);

	void delete(Long id);

	List<Product> search(Map<String, Object> filters, int offset, int limit);

}
