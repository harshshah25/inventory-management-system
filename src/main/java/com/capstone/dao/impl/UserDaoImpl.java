package com.capstone.dao.impl;


import com.capstone.dao.UserDao;
import com.capstone.model.User;

import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional
public class UserDaoImpl implements UserDao {
   
	@Autowired
    private SessionFactory sessionFactory;

    @Override
    public User findByUsername(String username){
        return (User) sessionFactory.getCurrentSession()
                .createQuery("from User u where u.username = :u")
                .setParameter("u", username)
                .uniqueResult();
    }

    @Override
    public User findById(Long id){
        return sessionFactory.getCurrentSession().get(User.class, id);
    }

    @Override
    public void save(User user){
        sessionFactory.getCurrentSession().saveOrUpdate(user);
    }
    
    @Override
    public User findByUsernameWithSupplier(String username) {
        return (User) sessionFactory.getCurrentSession()
            .createQuery("SELECT u FROM User u LEFT JOIN FETCH u.supplier WHERE u.username = :username")
            .setParameter("username", username)
            .uniqueResult();
    }
}