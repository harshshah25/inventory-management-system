package com.capstone.dto;

public class InventoryDTO {
	
    private Long id;
    private Long productId;
    private String changeType; // ADD/REMOVE/ADJUST
    private Integer quantity;
    private String note;
    
    public InventoryDTO() {}

    public InventoryDTO(Long id, Long productId, String changeType, Integer quantity, String note) {
        this.id = id;
        this.productId = productId;
        this.changeType = changeType;
        this.quantity = quantity;
        this.note = note;
    }

	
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
	public String getNote() {
		return note;
	}
	public void setNote(String note) {
		this.note = note;
	}
    
    
}