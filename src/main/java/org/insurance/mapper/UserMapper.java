package org.insurance.mapper;

import org.insurance.dto.UserDTO;
import org.insurance.model.User;
import org.mapstruct.Mapper;


@Mapper(componentModel = "spring")
public interface UserMapper {
	                                                                                     
    UserDTO toDTO(User user);
    User toEntity(UserDTO dto);
}
