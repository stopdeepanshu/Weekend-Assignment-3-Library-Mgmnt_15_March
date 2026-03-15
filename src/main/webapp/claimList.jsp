<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="org.insurance.model.User"%>

<%
User user = (User) session.getAttribute("user");
boolean isManager = user != null && "MANAGER".equalsIgnoreCase(user.getRole());
boolean isCSR = user != null && "CSR".equalsIgnoreCase(user.getRole());
%>

<!DOCTYPE html>
<html>
<head>
<title>Claims</title>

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

/* Main container */
.claim-container {
	max-width: 1100px;
	margin: auto;
}

/* Card */
.claim-card {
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

/* Table */
.table thead {
	background: #ff6b00;
	color: white;
}
</style>

</head>

<body>

	<div class="container claim-container">

		<div class="card claim-card">

			<div
				class="card-header card-header-orange d-flex justify-content-between align-items-center">

				<span>Claim Management</span>

				<button class="btn btn-danger btn-sm" onclick="logout()">Logout</button>

			</div>

			<div class="card-body">

				<%
				if (isCSR) {
				%>
				<a href="claimForm.jsp" class="btn btn-orange mb-3">Create Claim</a>
				<%
				}
				%>

				<table class="table table-bordered table-hover">

					<thead>
						<tr>
							<th>ID</th>
							<th>Claim Number</th>
							<th>Name</th>
							<th>Address</th>
							<th>Status</th>
							<th>Actions</th>
						</tr>
					</thead>

					<tbody id="claimTable"></tbody>

				</table>

			</div>

		</div>

	</div>

	<script>
		$(document).ready(function() {
			loadClaims();
		});

		function loadClaims() {

			$
					.ajax({

						url : "getAllClaims.action",

						success : function(res) {

							let rows = "";

							res.claims
									.forEach(function(c) {

										let badge = "";

										if (c.status === "NEW")
											badge = "<span class='badge bg-warning'>NEW</span>";

										if (c.status === "OPEN")
											badge = "<span class='badge bg-info'>OPEN</span>";

										if (c.status === "APPROVED")
											badge = "<span class='badge bg-success'>APPROVED</span>";

										rows += "<tr>";
										rows += "<td>" + c.id + "</td>";
										rows += "<td>" + c.claimNumber
												+ "</td>";
										rows += "<td>" + c.claimantName
												+ "</td>";
										rows += "<td>" + c.accidentAddress
												+ "</td>";
										rows += "<td>" + badge + "</td>";
										rows += "<td>";
	<%if (isCSR) {%>
		if (c.status === "NEW") {
											rows += "<button class='btn btn-secondary btn-sm me-2' onclick='editClaim("
													+ c.id + ")'>Edit</button>";
											rows += "<button class='btn btn-orange btn-sm me-2' onclick='submitClaim("
													+ c.id
													+ ")'>Submit</button>";
										}
	<%}%>
		
	<%if (isManager) {%>
		if (c.status !== "APPROVED") {
											rows += "<button class='btn btn-warning btn-sm me-2' onclick='editClaim("
													+ c.id + ")'>Edit</button>";
											rows += "<button class='btn btn-success btn-sm me-2' onclick='approveClaim("
													+ c.id
													+ ")'>Approve</button>";
										}
	<%}%>
		rows += "<button class='btn btn-danger btn-sm' onclick='deleteClaim("
												+ c.id + ")'>Delete</button>";

										rows += "</td>";
										rows += "</tr>";

									});

							$("#claimTable").html(rows);

						}

					});

		}

		function editClaim(id) {
			window.location = "claimForm.jsp?id=" + id;
		}

		function submitClaim(id) {

			$.ajax({

				url : "submitClaim.action",
				type : "POST",
				data : {
					id : id
				},

				success : function() {
					loadClaims();
				}

			});

		}

		function approveClaim(id) {

			$.ajax({

				url : "approveClaim.action",
				type : "POST",
				data : {
					id : id
				},

				success : function() {
					loadClaims();
				}

			});

		}

		function deleteClaim(id) {

			if (!confirm("Delete claim?"))
				return;

			$.ajax({

				url : "deleteClaim.action",
				type : "POST",
				data : {
					id : id
				},

				success : function() {
					loadClaims();
				}

			});

		}

		function logout() {

			$.ajax({

				url : "logout.action",

				success : function() {
					window.location = "login.jsp";
				}

			});

		}
	</script>

</body>
</html>