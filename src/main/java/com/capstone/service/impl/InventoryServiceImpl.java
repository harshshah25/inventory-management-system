package com.capstone.service.impl;

import com.capstone.dao.InventoryRecordDao;
import com.capstone.dao.ProductDao;
import com.capstone.dao.UserDao;
import com.capstone.model.InventoryRecord;
import com.capstone.model.Product;
import com.capstone.model.User;
import com.capstone.dto.InventoryDTO;
import com.capstone.service.InventoryService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import javax.persistence.OptimisticLockException;
import java.util.List;

@Service
@Transactional
public class InventoryServiceImpl implements InventoryService {
	
	@Autowired
	private ProductDao productDao;
	
	@Autowired
	private InventoryRecordDao inventoryRecordDao;
	
	@Autowired
	private UserDao userDao;

	@Override
	public InventoryRecord adjustStock(Long adminUserId, InventoryDTO dto) {
		Product p = productDao.findById(dto.getProductId());
		if (p == null)
			throw new IllegalArgumentException("Product not found");

		int delta = dto.getQuantity();
		String type = dto.getChangeType();
		if (!("ADD".equals(type) || "REMOVE".equals(type) || "ADJUST".equals(type))) {
			throw new IllegalArgumentException("Invalid change type");
		}

		int newStock;
		if ("ADD".equals(type))
			newStock = p.getCurrentStock() + Math.abs(delta);
		else if ("REMOVE".equals(type)) {
			newStock = p.getCurrentStock() - Math.abs(delta);
			if (newStock < 0)
				throw new IllegalArgumentException("Insufficient stock");
		} else { // ADJUST
			newStock = delta; // absolute set
			if (newStock < 0)
				throw new IllegalArgumentException("Stock cannot be negative");
		}

		// update product (optimistic locking handled by @Version)
		p.setCurrentStock(newStock);
		productDao.save(p); // will increment version via Hibernate

		// create inventory record
		InventoryRecord rec = new InventoryRecord();
		rec.setProduct(p);
		User u = (adminUserId != null) ? userDao.findById(adminUserId) : null;
		rec.setChangedBy(u);
		rec.setChangeType(type);
		rec.setQuantity(Math.abs(dto.getQuantity()));
		rec.setResultingStock(newStock);
		rec.setNote(dto.getNote());
		inventoryRecordDao.save(rec);
		return rec;
	}

	@Override
	public List<InventoryRecord> historyForProduct(Long productId, int offset, int limit) {
		return inventoryRecordDao.findByProduct(productId, offset, limit);
	}
}
