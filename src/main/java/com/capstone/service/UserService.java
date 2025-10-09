package com.capstone.service;

import com.capstone.model.User;

public interface UserService {

	User findByUsername(String username);
    User findById(Long id);
    void create(User user);
    void update(User user); 
    public User findByUsernameSupplier(String username);



}