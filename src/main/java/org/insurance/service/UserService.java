package org.insurance.service;

import org.insurance.dto.UserDTO;

public interface UserService {

    UserDTO login(String username, String password);

}