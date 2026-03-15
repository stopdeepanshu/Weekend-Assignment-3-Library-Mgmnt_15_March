package org.insurance.dao;

import org.insurance.model.User;

public interface UserDAO {

User login(String username,String password);

}
