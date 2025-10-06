package com.capstone.dao.impl;

import com.capstone.dao.SupplierDao;
import com.capstone.dto.InventoryDTO;
import com.capstone.model.Supplier;

import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.beans.factory.annotation.Autowired;
import java.util.List;
import java.util.Map;

import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional

public class SupplierDaoImpl implements SupplierDao {

	@Autowired
	private SessionFactory sessionFactory;

	@Override
	public Supplier findById(Long id) {
		return sessionFactory.getCurrentSession().get(Supplier.class, id);
	}
	
	@Override
    public void update(Supplier supplier) {
        sessionFactory.getCurrentSession().update(supplier);   
    }

    @Override
    public void delete(Supplier supplier) {
        sessionFactory.getCurrentSession().delete(supplier);   
    }

	@Override
	public void save(Supplier supplier) {
		sessionFactory.getCurrentSession().saveOrUpdate(supplier);
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<Supplier> findAll() {
		return sessionFactory.getCurrentSession().createQuery("from Supplier").list();
	}
	
	@Override
	@SuppressWarnings("unchecked")
	public List<InventoryDTO> fetchInventoryForSupplier(Long supplierId, Long productId) {
	    var session = sessionFactory.getCurrentSession();

	    String hql = "SELECT new com.capstone.dto.InventoryDTO(" +
	    	    " p.id, " +
	    	    " p.name, " +
	    	    " p.sku, " +
	    	    " COALESCE(p.currentStock, 0), " + // product’s current stock
	    	    " i.changeType, " +
	    	    " i.quantity, " +
	    	    " i.resultingStock, " +
	    	    " i.note, " +
	    	    " i.createdAt) " +
	    	    " FROM Product p LEFT JOIN InventoryRecord i ON p.id = i.product.id " +
	    	    " WHERE p.supplier.id = :supplierId";


	    if (productId != null) {
	        hql += " AND p.id = :productId";
	    }

	    var query = session.createQuery(hql, com.capstone.dto.InventoryDTO.class);
	    query.setParameter("supplierId", supplierId);
	    if (productId != null) {
	        query.setParameter("productId", productId);
	    }

	    return query.list();
	}
	
	@Override
	@SuppressWarnings("unchecked")
	public List<Map<String, Object>> getSupplierPerformanceReport() {
	    String hql = "SELECT new map(s.id as supplierId, s.name as supplierName, COUNT(p.id) as productCount, " +
	                 "AVG(p.currentStock * p.price) as avgInventoryValue) " +
	                 "FROM Supplier s LEFT JOIN Product p ON s.id = p.supplier.id " +
	                 "GROUP BY s.id, s.name";
	    return sessionFactory.getCurrentSession().createQuery(hql).list();
	}


}
