package org.insurance.action;

import java.time.LocalDate;
import java.time.Period;
import java.time.ZoneId;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpSession;
import org.apache.log4j.Logger;
import org.apache.struts2.ServletActionContext;
import org.insurance.dto.UserDTO;
import org.insurance.model.Claim;
import org.insurance.service.ClaimService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import com.opensymphony.xwork2.ActionSupport;

import lombok.Data;

@Component
@Data
public class ClaimAction extends ActionSupport {

//	UserDto userDto = new UserDto();

	private Claim claim;
	private List<Claim> claims;
	private int id;

	@Autowired
	private ApiResponse response;

	private static final Logger logger = Logger.getLogger(ClaimAction.class);

	@Autowired
	private ClaimService claimService;

	public Map<String, List<String>> getFieldErrors() {
		return super.getFieldErrors();
	}

	public ApiResponse getResponse() {
		return response;
	}

	public String saveClaim() {

		if (hasFieldErrors()) {
			response.setSuccess(false);
			response.setErrors(getFieldErrors());
			return SUCCESS;
		}

		HttpSession session = ServletActionContext.getRequest().getSession();
		UserDTO user = (UserDTO) session.getAttribute("user");

		if (user != null && "CSR".equalsIgnoreCase(user.getRole())) {
			claim.setStatus("NEW");
		}

		claimService.saveClaim(claim);
		response.setSuccess(true);
		logger.info("Claim saved successfully with ID: " + claim.getId() + " by user: " + user.getUsername());
		return SUCCESS;
	}

	public void validateSaveClaim() {

		if (claim.getAccidentDate() == null) {
			addFieldError("claim.accidentDate", "Accident Date is required");
		}

		if (claim.getAccidentAddress() == null || claim.getAccidentAddress().trim().isEmpty()) {
			addFieldError("claim.accidentAddress", "Accident Address is required");
		}

		if (claim.getClaimantName() == null || claim.getClaimantName().trim().isEmpty()) {

			addFieldError("claim.claimantName", "Claimant Name is required");
		}

		if (claim.getClaimantDob() == null) {
			addFieldError("claim.claimantDob", "Claimant DOB is required");
		}

		if (claim.getClaimantDob() != null) {

			LocalDate dob = claim.getClaimantDob().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();

			int age = Period.between(dob, LocalDate.now()).getYears();

			if (age < 18) {
				addFieldError("claim.claimantDob", "You are under age. Claimant must be 18+");
			}
		}
	}

	public String listClaims() {
		claims = claimService.getAllClaims();
		return SUCCESS;
	}

	public String editClaim() {
		claim = claimService.getClaimById(id);
		return SUCCESS;
	}

	public String updateClaim() {

		if (hasFieldErrors()) {
			response.setSuccess(false);
			response.setErrors(getFieldErrors());
			return SUCCESS;
		}

		HttpSession session = ServletActionContext.getRequest().getSession();
		UserDTO user = (UserDTO) session.getAttribute("user");

		Claim existingClaim = claimService.getClaimById(claim.getId());

		if (existingClaim == null) {
			return ERROR;
		}

		existingClaim.setClaimNumber(claim.getClaimNumber());
		existingClaim.setAccidentAddress(claim.getAccidentAddress());
		existingClaim.setAccidentDate(claim.getAccidentDate());
		existingClaim.setClaimantName(claim.getClaimantName());
		existingClaim.setClaimantDob(claim.getClaimantDob());

		if (user != null) {
			if ("MANAGER".equalsIgnoreCase(user.getRole())) {
				existingClaim.setStatus("OPEN");
			}
		}
		response.setSuccess(true);
		claimService.updateClaim(existingClaim);
		return SUCCESS;
	}

	public void validateUpdateClaim() {

		if (claim.getAccidentDate() == null) {
			addFieldError("claim.accidentDate", "Accident Date is required");
		}

		if (claim.getAccidentAddress() == null || claim.getAccidentAddress().trim().isEmpty()) {
			addFieldError("claim.accidentAddress", "Accident Address is required");
		}

		if (claim.getClaimantName() == null || claim.getClaimantName().trim().isEmpty()) {
			addFieldError("claim.claimantName", "Claimant Name is required");
		}

		if (claim.getClaimantDob() == null) {
			addFieldError("claim.claimantDob", "Claimant DOB is required");
		}

		if (claim.getClaimantDob() != null) {

			LocalDate dob = claim.getClaimantDob().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();

			int age = Period.between(dob, LocalDate.now()).getYears();

			if (age < 18) {
				addFieldError("claim.claimantDob", "You are under age. Claimant must be 18+");
			}
		}
	}

	public String deleteClaim() {

		claimService.deleteClaim(id);
		return SUCCESS;
	}

	public String approveClaim() {

		HttpSession session = ServletActionContext.getRequest().getSession(false);

		if (session == null || session.getAttribute("user") == null) {
			return LOGIN;
		}

		UserDTO user = (UserDTO) session.getAttribute("user");

		if (!"MANAGER".equalsIgnoreCase(user.getRole())) {
			return ERROR; // or show message
		}

		Claim existingClaim = claimService.getClaimById(id);
		existingClaim.setStatus("APPROVED");
		claimService.updateClaim(existingClaim);
		return SUCCESS;
	}

	public String submitClaim() {
		HttpSession session = ServletActionContext.getRequest().getSession();

		UserDTO user = (UserDTO) session.getAttribute("user");

		if (user != null && "CSR".equalsIgnoreCase(user.getRole())) {

			Claim existingClaim = claimService.getClaimById(id);

			if (existingClaim != null && "NEW".equalsIgnoreCase(existingClaim.getStatus())) {

				existingClaim.setStatus("OPEN");
				claimService.updateClaim(existingClaim);

			}
		}

		return SUCCESS;
	}

}