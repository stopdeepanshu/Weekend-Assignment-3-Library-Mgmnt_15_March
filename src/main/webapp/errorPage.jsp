<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Unauthorized</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>
body {
	background: linear-gradient(135deg, #dbeafe, #f0f9ff);
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	font-family: 'Segoe UI', sans-serif;
}

/* Glass Card */
.auth-card {
	border: none;
	border-radius: 20px;
	background: rgba(255, 255, 255, 0.75);
	backdrop-filter: blur(10px);
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
	padding: 40px;
	text-align: center;
	max-width: 400px;
	width: 100%;
}

/* Title */
.auth-title {
	color: #dc2626;
	font-size: 28px;
	font-weight: 700;
}

/* Subtitle */
.auth-subtitle {
	color: #475569;
	margin-top: 10px;
	margin-bottom: 25px;
}

/* Button */
.btn-soft {
	background: #60a5fa;
	color: white;
	border-radius: 8px;
	font-weight: 500;
	padding: 10px 20px;
}

.btn-soft:hover {
	background: #3b82f6;
}
</style>

</head>

<body>

	<div class="auth-card">

		<h1 class="auth-title"> Unauthorized</h1>

		<p class="auth-subtitle">
			You don’t have access to this page.<br>
			Please login to continue.
		</p>

		<a href="login.jsp">
			<button class="btn btn-soft">Go to Login</button>
		</a>

	</div>

</body>
</html>