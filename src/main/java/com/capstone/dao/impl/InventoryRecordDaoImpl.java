package com.capstone.dao.impl;


import com.capstone.dao.InventoryRecordDao;
import com.capstone.model.InventoryRecord;

import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.beans.factory.annotation.Autowired;
import java.util.List;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional
public class InventoryRecordDaoImpl implements InventoryRecordDao {
    @Autowired private SessionFactory sessionFactory;

    @Override
    public void save(InventoryRecord rec){
        sessionFactory.getCurrentSession().save(rec);
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<InventoryRecord> findByProduct(Long productId, int offset, int limit){
        org.hibernate.query.Query q = sessionFactory.getCurrentSession()
                .createQuery("from InventoryRecord ir where ir.product.id = :pid order by ir.createdAt desc")
                .setParameter("pid", productId);
        if(offset >= 0) q.setFirstResult(offset);
        if(limit > 0) q.setMaxResults(limit);
        return q.list();
    }
}
