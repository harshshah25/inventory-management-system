package com.capstone.service.impl;

import com.capstone.dao.ProductDao;
import com.capstone.model.Product;
import com.capstone.service.ProductService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.OptimisticLockException;
import java.util.List;
import java.util.Map;

@Service
@Transactional
public class ProductServiceImpl implements ProductService {
	@Autowired
	private ProductDao productDao;

	@Override
	public Product getById(Long id) {
		return productDao.findById(id);
	}

	@Override
	public Product getBySku(String sku) {
		return productDao.findBySku(sku);
	}

	@Override
	public void createOrUpdate(Product product) {
		productDao.save(product);
	}

	@Override
	public void delete(Long id) {
		Product p = productDao.findById(id);
		if (p != null)
			productDao.delete(p);
	}

	@Override
	public List<Product> search(Map<String, Object> filters, int offset, int limit) {
		return productDao.search(filters, offset, limit);
	}
}
