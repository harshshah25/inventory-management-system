package com.capstone.dao;

import com.capstone.model.User;

public interface UserDao {
    
	User findByUsername(String username);
    User findById(Long id);
    void save(User user);
    User findByUsernameWithSupplier(String username);


    
}