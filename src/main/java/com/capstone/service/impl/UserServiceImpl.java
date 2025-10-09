package com.capstone.service.impl;

import com.capstone.dao.UserDao;
import com.capstone.model.User;
import com.capstone.service.UserService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class UserServiceImpl implements UserService {
	@Autowired
	private UserDao userDao;

	@Override
	public User findByUsername(String username) {
		return userDao.findByUsername(username);
	}

	@Override
	public User findById(Long id) {
		return userDao.findById(id);
	}

	@Override
	public void create(User user) {
		userDao.save(user);
	}
	
	@Override
    public void update(User user) {
        userDao.save(user);
    }
	
	@Override
	public User findByUsernameSupplier(String username) {
	    return userDao.findByUsernameWithSupplier(username);
	}

}