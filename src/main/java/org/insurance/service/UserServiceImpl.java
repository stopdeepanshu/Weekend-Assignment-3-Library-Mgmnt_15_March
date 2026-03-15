package org.insurance.service;

import javax.transaction.Transactional;

import org.insurance.dao.UserDAO;
import org.insurance.dao.UserDAOImpl;
import org.insurance.model.User;
import org.springframework.stereotype.Service;

@Service
@Transactional
public class UserServiceImpl implements UserService {

	private UserDAO userDAO = new UserDAOImpl();

	@Override
	public User login(String username, String password) {

		return userDAO.login(username, password);

	}

}