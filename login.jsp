<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

<title>Secure Login</title>

<meta charset="UTF-8">

<link rel="stylesheet" href="style.css">

</head>

<body>

<div class="login-container">

<h2>🔐 Secure Health System Login</h2>

<%
String error = request.getParameter("error");

if("invalid".equals(error)){
%>

<p class="error-msg">⚠ Invalid username or password</p>

<%
}
else if("unauthorized".equals(error)){
%>

<p class="error-msg">⚠ Unauthorized user detected</p>

<%
}
else if("attack".equals(error)){
%>

<p class="attack-msg">🚨 Possible Cyber Attack Detected</p>

<%
}
%>


<form action="AuthServlet" method="post">

<label>Username:</label>
<input type="text" name="username" required>

<label>Password</label>
<input type="password" name="password" required>

<button type="submit">Login</button>

</form>

</div>

</body>
</html>