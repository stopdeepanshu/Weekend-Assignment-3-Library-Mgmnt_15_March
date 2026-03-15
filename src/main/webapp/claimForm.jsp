<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags"%>

<!DOCTYPE html>
<html>
<head>

<title>Claim Form</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
body {
	background: linear-gradient(135deg, #ff6b00, #ff9f43);
	min-height: 100vh;
	padding-top: 40px;
	font-family: Arial;
}

/* Card */
.claim-card {
	max-width: 600px;
	margin: auto;
	border: none;
	border-radius: 12px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

/* Header */
.card-header-orange {
	background: #ff6b00;
	color: white;
	font-size: 22px;
	font-weight: bold;
	text-align: center;
	border-radius: 12px 12px 0 0;
}

/* Buttons */
.btn-orange {
	background: #ff6b00;
	color: white;
	font-weight: bold;
}

.btn-orange:hover {
	background: #e65c00;
}

/* Validation */
.field-error {
	color: red;
	font-size: 14px;
	margin-top: 3px;
}
</style>

</head>

<body>

	<div class="card claim-card">

		<div class="card-header card-header-orange"> <u>Create / Edit Claim</u>
		</div>

		<div class="card-body">

			<input type="hidden" id="id">

			<div class="mb-3">
				<label class="form-label">Claim Number</label> <input type="text"
					id="claimNumber" class="form-control">
				<div class="field-error" id="claimNumberError"></div>
			</div>

			<div class="mb-3">
				<label class="form-label">Accident Date</label> <input type="date"
					id="accidentDate" class="form-control">
				<div class="field-error" id="accidentDateError"></div>
			</div>

			<div class="mb-3">
				<label class="form-label">Accident Address</label> <input
					type="text" id="accidentAddress" class="form-control">
				<div class="field-error" id="accidentAddressError"></div>
			</div>

			<div class="mb-3">
				<label class="form-label">Claimant Name</label> <input type="text"
					id="claimantName" class="form-control">
				<div class="field-error" id="claimantNameError"></div>
			</div>

			<div class="mb-3">
				<label class="form-label">Claimant DOB</label> <input type="date"
					id="claimantDob" class="form-control">
				<div class="field-error" id="claimantDobError"></div>
			</div>

			<div class="d-flex gap-2">

				<button class="btn btn-orange" onclick="saveOrUpdate()">Save</button>

				<a href="claimList.jsp" class="btn btn-secondary">Back</a>

			</div>

		</div>

	</div>

	<script>
		$(document).ready(function() {

			const params = new URLSearchParams(window.location.search);
			const id = params.get("id");

			if (id) {
				loadClaim(id);
			}

		});

		function loadClaim(id) {

			$.ajax({

				url : "getClaimById.action",

				data : {
					id : id
				},

				success : function(c) {

					$("#id").val(c.id);
					$("#claimNumber").val(c.claimNumber);
					$("#accidentAddress").val(c.accidentAddress);
					$("#claimantName").val(c.claimantName);

					if (c.accidentDate)
						$("#accidentDate").val(c.accidentDate.split("T")[0]);

					if (c.claimantDob)
						$("#claimantDob").val(c.claimantDob.split("T")[0]);

				}

			});

		}

		function clearErrors() {
			$(".field-error").text("");
		}

		function saveOrUpdate() {

			clearErrors();

			let id = $("#id").val();
			let url = id ? "updateClaim.action" : "saveClaim.action";

			$.ajax({

				url : url,
				type : "POST",

				data : {

					"claim.id" : id,
					"claim.claimNumber" : $("#claimNumber").val(),
					"claim.accidentAddress" : $("#accidentAddress").val(),
					"claim.accidentDate" : $("#accidentDate").val(),
					"claim.claimantName" : $("#claimantName").val(),
					"claim.claimantDob" : $("#claimantDob").val()

				},

				success : function(res) {

					if (res.fieldErrors) {

						$.each(res.fieldErrors, function(field, messages) {

							let fieldName = field.split(".")[1];
							$("#" + fieldName + "Error").text(messages[0]);

						});

					} else {

						window.location = "claimList.jsp";

					}

				}

			});

		}
	</script>

</body>
</html>