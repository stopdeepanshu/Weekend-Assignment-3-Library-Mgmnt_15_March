package org.insurance.config;

import org.insurance.mapper.UserMapper;
import org.mapstruct.factory.Mappers;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

@Configuration
@ComponentScan(basePackages = "org.insurance")
public class SpringConfig {

	 @Bean
	    public UserMapper userMapper() {
	        return Mappers.getMapper(UserMapper.class);
	    }
	
}
