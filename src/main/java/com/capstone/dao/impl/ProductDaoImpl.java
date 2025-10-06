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
}
