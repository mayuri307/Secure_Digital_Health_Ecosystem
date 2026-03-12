<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Security Dashboard</title>

<meta charset="UTF-8">

<style>

body{
font-family:Arial;
margin:0;
background:#0a1f44;
color:white;
}

.navbar{
background:#08152a;
padding:15px;
display:flex;
justify-content:space-between;
}

.navbar a{
color:white;
text-decoration:none;
margin-left:20px;
}

.container{
padding:30px;
}

.card{
background:#132f63;
padding:20px;
border-radius:8px;
margin-bottom:20px;
}

.alert{
background:red;
padding:15px;
border-radius:6px;
font-weight:bold;
}

.safe{
background:green;
padding:15px;
border-radius:6px;
font-weight:bold;
}

table{
width:100%;
background:white;
color:black;
border-collapse:collapse;
}

th,td{
padding:10px;
border:1px solid #ccc;
text-align:center;
}

th{
background:#0a1f44;
color:white;
}

</style>

</head>

<body>

<div class="navbar">
<div>🔐 Secure Health Dashboard</div>

<div>
<a href="home.html">Home</a>
<a href="logs.jsp">View Logs</a>
</div>
</div>

<div class="container">

<h2>Cybersecurity Monitoring Panel</h2>

<%
Connection con=null;
Statement st=null;
ResultSet rs=null;

boolean alertExists=false;

try{

Class.forName("oracle.jdbc.driver.OracleDriver");

con=DriverManager.getConnection(
"jdbc:oracle:thin:@localhost:1521:xe",
"system",
"manager");

st=con.createStatement();

rs=st.executeQuery("SELECT * FROM ALERT");

if(rs.next()){
alertExists=true;
}

}catch(Exception e){
out.println(e);
}

if(alertExists){
%>

<div class="alert">
🚨 SECURITY ALERT DETECTED
</div>

<%
}else{
%>

<div class="safe">
✔ System Status: Secure
</div>

<%
}
%>

<br>

<div class="card">

<h3>Recent Security Alerts</h3>

<table>

<tr>
<th>Alert ID</th>
<th>User</th>
<th>Reason</th>
<th>Timestamp</th>
</tr>

<%

try{

rs=st.executeQuery(
"SELECT ALERT_ID,USERNAME,REASON,TIMESTAMP FROM ALERT ORDER BY TIMESTAMP DESC");

while(rs.next()){
%>

<tr>
<td><%=rs.getInt(1)%></td>
<td><%=rs.getString(2)%></td>
<td><%=rs.getString(3)%></td>
<td><%=rs.getString(4)%></td>
</tr>

<%
}

}catch(Exception e){
out.println(e);
}

%>

</table>

</div>

</div>

</body>
</html>