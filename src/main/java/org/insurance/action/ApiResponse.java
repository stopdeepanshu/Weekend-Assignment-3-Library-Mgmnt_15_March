package org.insurance.action;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Component;

@Component
public class ApiResponse {

	private boolean success;
	private Map<String, List<String>> errors;

	public boolean isSuccess() {
		return success;
	}

	public void setSuccess(boolean success) {
		this.success = success;
	}

	public Map<String, List<String>> getErrors() {
		return errors;
	}

	public void setErrors(Map<String, List<String>> errors) {
		this.errors = errors;
	}
}
