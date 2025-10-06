package com.capstone.dao.impl;


import com.capstone.dao.ProductDao;
import com.capstone.model.Product;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.criteria.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Repository
@Transactional
public class ProductDaoImpl implements ProductDao {
    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Product findById(Long id){
        return sessionFactory.getCurrentSession().get(Product.class, id);
    }

    @Override
    public Product findBySku(String sku){
        return (Product) sessionFactory.getCurrentSession()
            .createQuery("from Product p where p.sku = :s")
            .setParameter("s", sku)
            .uniqueResult();
    }

    @Override
    public void save(Product product){
        sessionFactory.getCurrentSession().saveOrUpdate(product);
    }

    @Override
    public void delete(Product product){
        sessionFactory.getCurrentSession().delete(product);
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<Product> search(Map<String,Object> filters, int offset, int limit){
        
    	Session session = sessionFactory.getCurrentSession();
        CriteriaBuilder cb = session.getCriteriaBuilder();
        CriteriaQuery<Product> cq = cb.createQuery(Product.class);
        Root<Product> root = cq.from(Product.class);
        List<Predicate> preds = new ArrayList<>();
        
        if(filters.get("name") != null){
            preds.add(cb.like(cb.lower(root.get("name")), "%" + filters.get("name").toString().toLowerCase() + "%"));
        }
        if(filters.get("sku") != null){
            preds.add(cb.equal(root.get("sku"), filters.get("sku")));
        }
        if(filters.get("supplierId") != null){
            preds.add(cb.equal(root.get("supplier").get("id"), filters.get("supplierId")));
        }
        if(filters.get("minPrice") != null){
            preds.add(cb.ge(root.get("price"), (Double)filters.get("minPrice")));
        }
        if(filters.get("maxPrice") != null){
            preds.add(cb.le(root.get("price"), (Double)filters.get("maxPrice")));
        }
        if(filters.get("minStock") != null){
            preds.add(cb.ge(root.get("currentStock"), (Integer)filters.get("minStock")));
        }
        if(filters.get("maxStock") != null){
            preds.add(cb.le(root.get("currentStock"), (Integer)filters.get("maxStock")));
        }
        
        cq.where(preds.toArray(new Predicate[0]));
        cq.orderBy(cb.desc(root.get("createdAt")));
        javax.persistence.Query q = session.createQuery(cq);
        if(offset >= 0) q.setFirstResult(offset);
        if(limit > 0) q.setMaxResults(limit);
        return q.getResultList();
        
    }
//    @Override
//    @SuppressWarnings("unchecked")
//    public List<Map<String, Object>> getLowStockProducts() {
//        String hql = "SELECT new map(p.id as id, p.name as name, p.sku as sku, p.currentStock as quantity, p.minStock as minStock) " +
//                     "FROM Product p WHERE p.currentStock < p.minStock";
//        return sessionFactory.getCurrentSession().createQuery(hql).list();
//    }
    @Override
    @SuppressWarnings("unchecked")
    public List<Map<String, Object>> getLowStockProducts() {
        int minStockThreshold = 5; // default threshold
        String hql = "SELECT new map(p.id as id, p.name as name, p.sku as sku, p.currentStock as quantity) " +
                     "FROM Product p WHERE p.currentStock < :minStockThreshold";
        return sessionFactory.getCurrentSession()
                             .createQuery(hql)
                             .setParameter("minStockThreshold", minStockThreshold)
                             .list();
    }


    @Override
    @SuppressWarnings("unchecked")
    public List<Map<String, Object>> getInventoryValueReport() {
        String hql = "SELECT new map(p.id as id, p.name as name, p.currentStock as quantity, p.price as unitPrice, " +
                     "(p.currentStock * p.price) as totalValue) FROM Product p";
        return sessionFactory.getCurrentSession().createQuery(hql).list();
    }

//    @Override
//    @SuppressWarnings("unchecked")
//    public List<Map<String, Object>> getProductsByDateRange(String fromDate, String toDate) {
//        String hql = "SELECT new map(p.id as id, p.name as name, p.sku as sku, p.currentStock as quantity, p.price as unitPrice) " +
//                     "FROM Product p WHERE p.createdAt BETWEEN :fromDate AND :toDate";
//        return sessionFactory.getCurrentSession()
//                             .createQuery(hql)
//                             .setParameter("fromDate", java.sql.Date.valueOf(fromDate))
//                             .setParameter("toDate", java.sql.Date.valueOf(toDate))
//                             .list();
//    }
    

    @Override
    @SuppressWarnings("unchecked")
    public List<Map<String, Object>> getProductsByDateRange(String fromDate, String toDate) {
        LocalDateTime from = LocalDate.parse(fromDate).atStartOfDay();
        LocalDateTime to = LocalDate.parse(toDate).atTime(23, 59, 59); // end of day

        String hql = "SELECT new map(p.id as id, p.name as name, p.sku as sku, p.currentStock as quantity, p.price as unitPrice) " +
                     "FROM Product p WHERE p.createdAt BETWEEN :fromDate AND :toDate";

        return sessionFactory.getCurrentSession()
                             .createQuery(hql)
                             .setParameter("fromDate", from)
                             .setParameter("toDate", to)
                             .list();
    }


    
    
}
