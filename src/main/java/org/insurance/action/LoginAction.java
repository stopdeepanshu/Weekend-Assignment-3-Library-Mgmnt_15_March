package org.insurance.action;

import javax.servlet.http.HttpSession;

import org.apache.struts2.ServletActionContext;
import org.insurance.dto.UserDTO;
import org.insurance.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.opensymphony.xwork2.ActionSupport;

@Component
public class LoginAction extends ActionSupport {

	private String username;
	private String password;
	private boolean success;

	@Autowired
	ApiResponse response;

	@Autowired
	private UserService userService;

	public String execute() {
		if (hasFieldErrors()) {
			response.setSuccess(false);
			return SUCCESS;
		}
		response.setSuccess(true);
		return SUCCESS;
	}

	public String login() {
//		User user = userService.login(username, password);
		UserDTO userDto = userService.login(username, password);

		if (userDto != null) {
			HttpSession session = ServletActionContext.getRequest().getSession();
//			UserDTO user = (UserDTO) session.getAttribute("user");			
			  session.setAttribute("user", userDto);
			success = true;
			return SUCCESS;
		}
		success = false;
		return ERROR;
	}

	public String logout() {
		HttpSession session = ServletActionContext.getRequest().getSession();
		session.invalidate();
		return SUCCESS;
	}

	public boolean isSuccess() {
		return success;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
}