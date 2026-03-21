package org.insurance.service;

import java.util.List;

import javax.transaction.Transactional;
import org.apache.log4j.Logger;
import org.insurance.dao.ClaimDAO;
import org.insurance.model.Claim;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
@Transactional
public class ClaimServiceImpl implements ClaimService {

	private static final Logger logger = Logger.getLogger(ClaimServiceImpl.class);

	@Autowired
	private ClaimDAO claimDAO;

	@Override
	public void saveClaim(Claim claim) {
		logger.info("Entering claim save method.");
		claim.setStatus("NEW");
		claimDAO.saveClaim(claim);
		logger.info("Claim saved successfully with ID: " + claim.getId());
	}

	@Override
	public List<Claim> getAllClaims() {
		logger.info("Fetching all claims from database.");
		List<Claim> list = claimDAO.getAllClaims();
		logger.info("Total claims fetched: " + list.size());
		return list;
	}

	@Override
	public Claim getClaimById(int id) {
		return claimDAO.getClaimById(id);
	}

	@Override
	public void updateClaim(Claim claim) {

		logger.info("Updating claim ID: " + claim.getId());
		claimDAO.updateClaim(claim);
		logger.info("Claim updated successfully with ID: " + claim.getId());
		
	}

	@Override
	public void deleteClaim(int id) {
		logger.warn("Deleting claim with ID: " + id);
		claimDAO.deleteClaim(id);
		logger.info("Claim deleted succesfully.");
	}

}
