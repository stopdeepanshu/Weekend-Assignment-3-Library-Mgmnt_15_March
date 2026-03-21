package org.insurance.dao;

import org.hibernate.Session;
import org.hibernate.query.Query;
import org.insurance.model.User;
import org.insurance.util.HibernateUtil;
import org.springframework.stereotype.Repository;

@Repository
public class UserDAOImpl implements UserDAO {

	@Override
	public User login(String username) {

		/*
		 * Session session = HibernateUtil.getSessionFactory().openSession(); User user
		 * = session.createQuery("from User where username = :username",
		 * User.class).setParameter("username", username).uniqueResult();
		 * session.close(); return user;
		 */

		Session session = HibernateUtil.getSessionFactory().openSession();

		Query<User> query = session.createQuery("from User where username = :username", User.class);
		query.setParameter("username", username);
		query.setCacheable(true);
		User user = query.uniqueResult();
		session.close();
		return user;
	}

}
