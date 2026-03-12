<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>

<head>

<title>Security Access Logs</title>

<meta charset="UTF-8">

<link rel="stylesheet" href="style.css">

</head>

<body>

<h1>🔐 Secure Health System</h1>

<h2>📜 Access Log Monitoring</h2>

<p style="text-align:center;">
This page displays all login attempts recorded in the system.
Administrators can monitor suspicious activity and failed login attempts.
</p>

<%
Connection con = DriverManager.getConnection(
"jdbc:oracle:thin:@localhost:1521:xe","system","manager");

Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
"SELECT * FROM ACCESS_LOG ORDER BY timestamp DESC");
%>

<table>

<tr>
<th>Username</th>
<th>IP Address</th>
<th>Status</th>
<th>Timestamp</th>
</tr>

<%
while(rs.next()){
%>

<tr>
<td><%= rs.getString("username") %></td>
<td><%= rs.getString("ip_address") %></td>
<td><%= rs.getString("status") %></td>
<td><%= rs.getTimestamp("timestamp") %></td>
</tr>

<%
}
%>

</table>

</body>
</html>