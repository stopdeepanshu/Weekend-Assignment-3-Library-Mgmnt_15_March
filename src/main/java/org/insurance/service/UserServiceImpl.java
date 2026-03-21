package org.insurance.service;

import javax.transaction.Transactional;

import org.insurance.dao.UserDAO;
import org.insurance.dto.UserDTO;
import org.insurance.mapper.UserMapper;
import org.insurance.model.User;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
@Transactional
public class UserServiceImpl implements UserService {

	@Autowired
	private UserDAO userDAO;

//	@Override
//	public User login(String username, String password) {
//
//		return userDAO.login(username, password);
//
//	}
	@Autowired
	UserMapper userMapper;

	@Override
	public UserDTO login(String username, String password) {

		User user = userDAO.login(username);
		if (user != null) {
			boolean match = BCrypt.checkpw(password, user.getPassword());
			if (match) {
				return userMapper.toDTO(user);
			}
		}
		return null;
	}
}
