package org.insurance.service;

import org.insurance.model.User;

public interface UserService {

    User login(String username, String password);

}