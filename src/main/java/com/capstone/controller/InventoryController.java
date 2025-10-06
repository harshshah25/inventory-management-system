package com.capstone.controller;

import com.capstone.dto.InventoryDTO;
import com.capstone.model.InventoryRecord;
import com.capstone.security.JwtTokenUtil;
import com.capstone.service.InventoryService;
import com.capstone.service.ProductService;
import com.capstone.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;
import java.util.*;

import javax.servlet.http.HttpServletRequest;

@RestController
@RequestMapping("/api/admin/inventory")
public class InventoryController {
	
	@Autowired
	private InventoryService inventoryService;
	
	@Autowired
	private ProductService productService;
	
	@Autowired
	private UserService userService;

	@PostMapping("/manageInventory")
	@PreAuthorize("hasRole('ADMIN')")
	public InventoryRecord adjust(@RequestBody InventoryDTO dto, Authentication auth, HttpServletRequest request) {
//	    if (auth == null) {
//	        throw new RuntimeException("Authentication is null — JWT not processed!");
//	    }
//		
		String token = request.getHeader("Authorization").replace("Bearer ", "");
		String username = JwtTokenUtil.getUsernameFromToken(token);

		com.capstone.model.User u = userService.findByUsername(username);
		return inventoryService.adjustStock(u.getId(), dto);
	}

	@GetMapping("/{productId}/history")
	@PreAuthorize("hasAnyRole('ADMIN','SUPPLIER')")
	public List<InventoryRecord> history(@PathVariable Long productId, Authentication auth) {
		// authorize: admin can view any, supplier only their products
		com.capstone.model.User u = userService.findByUsername(auth.getName());
		if ("SUPPLIER".equals(u.getRole())) {
			if (!productService.getById(productId).getSupplier().getId().equals(u.getSupplier().getId())) {
				throw new RuntimeException("Forbidden");
			}
		}
		return inventoryService.historyForProduct(productId, 0, 100);
	}
}
