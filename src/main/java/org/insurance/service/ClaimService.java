package org.insurance.service;

import java.util.List;

import org.insurance.model.Claim;

public interface ClaimService {

	void saveClaim(Claim claim);

	List<Claim> getAllClaims();

	Claim getClaimById(int id);

	void updateClaim(Claim claim);
	void deleteClaim(int id);

}