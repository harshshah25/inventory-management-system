package com.capstone.service;

import com.capstone.dto.InventoryDTO;

import com.capstone.model.InventoryRecord;

import java.util.List;

public interface InventoryService {

	InventoryRecord adjustStock(Long adminUserId, InventoryDTO dto);

	List<InventoryRecord> historyForProduct(Long productId, int offset, int limit);

}
