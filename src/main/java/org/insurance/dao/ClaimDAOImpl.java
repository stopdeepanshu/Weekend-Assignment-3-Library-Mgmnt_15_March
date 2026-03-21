package org.insurance.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.insurance.model.Claim;
import org.insurance.model.User;
import org.insurance.util.HibernateUtil;
import org.springframework.stereotype.Repository;

@Repository
public class ClaimDAOImpl implements ClaimDAO {
	
    @Override
    public void saveClaim(Claim claim) {
    	
        Session session = HibernateUtil.getSessionFactory().openSession();
        
        Transaction tx = session.beginTransaction();

        session.save(claim);
        tx.commit();
        session.close();
    }

    @Override
    public List<Claim> getAllClaims() {

        Session session = HibernateUtil.getSessionFactory().openSession();
        Query<Claim> query = session.createQuery("from Claim order by id desc", Claim.class);
        query.setCacheable(true);
        
        List<Claim> list = query.list();
        session.close();
         
        return list;
    }

    @Override
    public Claim getClaimById(int id) {

        Session session = HibernateUtil.getSessionFactory().openSession();

        Claim claim = session.get(Claim.class, id);

        session.close();

        return claim;
    }

    @Override
    public void updateClaim(Claim claim) {

        Session session = HibernateUtil.getSessionFactory().openSession();

        Transaction tx = session.beginTransaction();

        session.update(claim);
        
        tx.commit();
       
        session.close();
    }
    
    @Override
    public void deleteClaim(int id) {

        Session session = HibernateUtil.getSessionFactory().openSession();

        Transaction tx = session.beginTransaction();

        Claim claim = session.get(Claim.class, id);

        if(claim != null){
            session.delete(claim);
        }

        tx.commit();

        session.close();
    }

}