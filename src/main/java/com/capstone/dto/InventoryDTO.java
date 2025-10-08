package com.capstone.dto;

import java.time.LocalDateTime;

public class InventoryDTO {
    
    private Long id;
    private Long productId;
    private String productName;
    private String sku;
    private Integer currentStock;
    private String changeType;
    private Integer quantity;
    private Integer resultingStock;
    private String note;
    private LocalDateTime createdAt;
    
    public InventoryDTO() {}

    // Constructor matching the HQL query in SupplierDaoImpl
    public InventoryDTO(Long productId, String productName, String sku, Integer currentStock,
                       String changeType, Integer quantity, Integer resultingStock, 
                       String note, LocalDateTime createdAt) {
        this.productId = productId;
        this.productName = productName;
        this.sku = sku;
        this.currentStock = currentStock;
        this.changeType = changeType;
        this.quantity = quantity;
        this.resultingStock = resultingStock;
        this.note = note;
        this.createdAt = createdAt;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public Long getProductId() {
        return productId;
    }
    
    public void setProductId(Long productId) {
        this.productId = productId;
    }
    
    public String getProductName() {
        return productName;
    }
    
    public void setProductName(String productName) {
        this.productName = productName;
    }
    
    public String getSku() {
        return sku;
    }
    
    public void setSku(String sku) {
        this.sku = sku;
    }
    
    public Integer getCurrentStock() {
        return currentStock;
    }
    
    public void setCurrentStock(Integer currentStock) {
        this.currentStock = currentStock;
    }
    
    public String getChangeType() {
        return changeType;
    }
    
    public void setChangeType(String changeType) {
        this.changeType = changeType;
    }
    
    public Integer getQuantity() {
        return quantity;
    }
    
    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }
    
    public Integer getResultingStock() {
        return resultingStock;
    }
    
    public void setResultingStock(Integer resultingStock) {
        this.resultingStock = resultingStock;
    }
    
    public String getNote() {
        return note;
    }
    
    public void setNote(String note) {
        this.note = note;
    }
    
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}
