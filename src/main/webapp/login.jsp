<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags"%>

<!DOCTYPE html>
<html>
<head>

<title>Insurance Claim Login</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
body {
	background: linear-gradient(135deg, #dbeafe, #f0f9ff);
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	font-family: 'Segoe UI', sans-serif;
}

/* Glass Card */
.login-card {
	width: 380px;
	border-radius: 20px;
	padding: 25px;
	background: rgba(255, 255, 255, 0.7);
	backdrop-filter: blur(10px);
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
	border: none;
}

/* Header */
.login-header {
	text-align: center;
	font-size: 22px;
	font-weight: 600;
	color: #2563eb;
	margin-bottom: 20px;
}

/* Inputs */
.form-control {
	border-radius: 10px;
	border: 1px solid #dbeafe;
	padding: 10px;
	transition: 0.3s;
}

.form-control:focus {
	border-color: #93c5fd;
	box-shadow: 0 0 8px rgba(147, 197, 253, 0.5);
}

/* Button */
.btn-soothing {
	background: #60a5fa;
	color: white;
	border-radius: 10px;
	font-weight: 500;
	transition: 0.3s;
}

.btn-soothing:hover {
	background: #3b82f6;
}

/* Error message */
#msg {
	font-size: 14px;
}
</style>

</head>

<body>

	<div class="login-card">

		<div class="login-header">Insurance Claim System</div>

		<div id="msg" class="text-danger mt-3 text-center"></div>
	
		<div class="mb-3">
			<label class="form-label">Username</label> <input type="text"
				id="username" class="form-control">
			<div class="field-error text-danger" id="usernameError"></div>
		</div>

		<div class="mb-3">
			<label class="form-label">Password</label> <input type="password"
				id="password" class="form-control">
			<div class="field-error text-danger" id="passwordError"></div>
		</div>

		<button class="btn btn-soothing w-100" onclick="login()">Login</button>


	</div>

	<script>
		function clearErrors() {
			$(".field-error").text("");
		}

		function login() {

			clearErrors(); // 🔥 important

			let username = $("#username").val().trim();
			let password = $("#password").val().trim();

			let isValid = true;

			if (!username) {
				$("#usernameError").text("Username is required ❗");
				isValid = false;
			}

			if (!password) {
				$("#passwordError").text("Password is required ❗");
				isValid = false;
			}

			if (!isValid)
				return;

			$.ajax({
				url : "login.action",
				type : "POST",
				dataType : "json",

				data : {
					username : username,
					password : password
				},

				success : function(res) {

					if (res.success) {
						$("#msg").removeClass("text-danger").addClass(
								"text-success").text("Login successful! ");

						setTimeout(function() {
							window.location = "claimList.jsp";
						}, 1500);

					} else {
						$("#msg").text("Invalid credentials!!");
					}
				},

				error : function() {
					$("#msg").removeClass("text-success").addClass(
							"text-danger").text("Server error");
				}
			});
		}
	</script>

</body>
</html>