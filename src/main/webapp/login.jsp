<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Insurance Claim Login</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
body {
	background: linear-gradient(135deg, #ff6b00, #ff9f43);
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	font-family: Arial;
}

/* Login Card */
.login-card {
	width: 400px;
	border: none;
	border-radius: 12px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

/* Header */
.login-header {
	background: #ff6b00;
	color: white;
	border-radius: 12px 12px 0 0;
	padding: 15px;
	text-align: center;
	font-size: 22px;
	font-weight: bold;
}

/* Button */
.btn-orange {
	background: #ff6b00;
	color: white;
	font-weight: bold;
}

.btn-orange:hover {
	background: #e65c00;
}
</style>

</head>

<body>

	<div class="card login-card">

		<div class="login-header">Insurance Claim System</div>

		<div class="card-body">

			<div class="mb-3">

				<label class="form-label">Username</label> <input type="text"
					id="username" class="form-control">

			</div>

			<div class="mb-3">

				<label class="form-label">Password</label> <input type="password"
					id="password" class="form-control">

			</div>

			<button class="btn btn-orange w-100" onclick="login()">Login</button>

			<div id="msg" class="text-danger mt-3 text-center"></div>

		</div>

	</div>

	<script>
		function login() {

			$.ajax({

				url : "login.action",
				type : "POST",

				data : {
					username : $("#username").val(),
					password : $("#password").val()
				},

				success : function() {

					window.location = "claimList.jsp";

				},

				error : function() {

					$("#msg").text("Invalid login");

				}

			});

		}
	</script>

</body>
</html>