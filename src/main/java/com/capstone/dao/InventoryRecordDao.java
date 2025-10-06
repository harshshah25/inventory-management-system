package com.capstone.dao;

import com.capstone.model.InventoryRecord;

import java.util.List;

public interface InventoryRecordDao {

	void save(InventoryRecord rec);
    List<InventoryRecord> findByProduct(Long productId, int offset, int limit);

}
