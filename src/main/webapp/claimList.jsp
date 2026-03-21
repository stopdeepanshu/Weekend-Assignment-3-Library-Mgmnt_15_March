<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="org.insurance.dto.UserDTO"%>

<%
UserDTO user = (UserDTO) session.getAttribute("user");
boolean isManager = user != null && "MANAGER".equalsIgnoreCase(user.getRole());
boolean isCSR = user != null && "CSR".equalsIgnoreCase(user.getRole());
%>

<%
if (user == null) {
	response.sendRedirect("errorPage.jsp");
	return;
}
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
	background: linear-gradient(135deg, #dbeafe, #f0f9ff);
	min-height: 100vh;
	padding-top: 40px;
	font-family: 'Segoe UI', sans-serif;
}

.claim-container {
	max-width: 1100px;
	margin: auto;
}

.claim-card {
	border: none;
	border-radius: 20px;
	background: rgba(255, 255, 255, 0.75);
	backdrop-filter: blur(10px);
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
}

.card-header-soft {
	color: #2563eb;
	font-size: 22px;
	font-weight: 600;
	background: transparent;
	border-bottom: 1px solid #e0f2fe;
}

.btn-soft {
	background: #60a5fa;
	color: white;
	border-radius: 8px;
	font-weight: 500;
}

.btn-soft:hover {
	background: #3b82f6;
}

.btn-light-soft {
	background: #e0f2fe;
	border-radius: 8px;
}

.btn-light-soft:hover {
	background: #bae6fd;
}
.table {
	border-radius: 10px;
	overflow: hidden;
}

.table thead {
	background: #bfdbfe;
	color: #1e3a8a;
}

.table-hover tbody tr:hover {
	background-color: #f0f9ff;
}
</style>

</head>

<body>
<div class="container claim-container">

    <div class="card claim-card">

        <div class="card-header card-header-soft">
            <div class="d-flex justify-content-between align-items-center">
                <span>Claim Management</span>
                <button class="btn btn-light-soft btn-sm" onclick="logout()">Logout</button>
            </div>

            <div id="msg" class="msg-center text-danger"></div>
        </div>

        <div class="card-body">

            <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">

                <% if (isCSR) { %>
                    <a href="claimForm.jsp" class="btn btn-soft">+ Create Claim</a>
                <% } %>

                <input type="text" id="searchInput"
                       class="form-control search-box"
                       placeholder="🔍 Search claims...">

            </div>

         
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

			$.ajax({

						url : "getAllClaims.action",

						success : function(res) {

							let rows = "";

							res.claims
									.forEach(function(c) {

										let badge = "";

										if (c.status && c.status.trim().toUpperCase() === "NEW")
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

											rows += "<button class='btn btn-soft btn-sm me-2' onclick='submitClaim("
													+ c.id
													+ ")'>Submit</button>";

											rows += "<button class='btn btn-danger btn-sm' onclick='deleteClaim("
													+ c.id
													+ ")'>Delete</button>";

										}
	<%}%>
		
	<%if (isManager) {%>
		if (c.status !== "APPROVED") {

											rows += "<button class='btn btn-light-soft btn-sm me-2' onclick='editClaim("
													+ c.id + ")'>Edit</button>";

											rows += "<button class='btn btn-success btn-sm me-2' onclick='approveClaim("
													+ c.id
													+ ")'>Approve</button>";

										}
	<%}%>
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
		
		
		$("#searchInput").on("keyup", function () {

		    let value = $(this).val().toLowerCase();

		    $("#claimTable tr").filter(function () {

		        $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);

		    });

		});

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