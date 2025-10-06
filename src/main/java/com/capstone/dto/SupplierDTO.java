package com.capstone.dto;

public class SupplierDTO {

	private Long id;
	private String name;
	private String contactInfo;
	private String address;
    private String companyName;
    private String email;
    private String phone;

    

	public SupplierDTO() {}
    
    public SupplierDTO(Long id, String name, String address, String contactInfo, String email, String companyName) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.address = address;
        this.companyName = companyName;
        this.contactInfo = contactInfo;
    }

    
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getContactInfo() {
		return contactInfo;
	}

	public void setContactInfo(String contactInfo) {
		this.contactInfo = contactInfo;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}
	
	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getCompanyName() {
        return companyName;
    }
    
	public void setCompanyName(String companyName) {
        this.companyName = companyName;
    }
	
	public String getPhone() {
		return phone;
	}
	
	public void setPhone(String phone) {
		this.phone = phone;
	}
}
