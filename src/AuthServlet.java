import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class AuthServlet extends HttpServlet {

static int failedAttempts = 0;

protected void doPost(HttpServletRequest request,
HttpServletResponse response) throws ServletException, IOException {

String username = request.getParameter("username");
String password = request.getParameter("password");

try{

Connection con = DriverManager.getConnection(
"jdbc:oracle:thin:@localhost:1521:xe","system","manager");

if(username.equals("admin") && password.equals("admin123")){

failedAttempts = 0;

PreparedStatement ps = con.prepareStatement(
"INSERT INTO ACCESS_LOG(username,ip_address,status) VALUES(?,?,?)");

ps.setString(1, username);
ps.setString(2, request.getRemoteAddr());
ps.setString(3, "SUCCESS");

ps.executeUpdate();

response.sendRedirect("dashboard.jsp");

}
else{

failedAttempts++;

PreparedStatement ps = con.prepareStatement(
"INSERT INTO ACCESS_LOG(username,ip_address,status) VALUES(?,?,?)");

ps.setString(1, username);
ps.setString(2, request.getRemoteAddr());
ps.setString(3, "FAILED");

ps.executeUpdate();

if(failedAttempts >= 3){

PreparedStatement alert = con.prepareStatement(
"INSERT INTO ALERT(alert_id,username,reason,timestamp) VALUES(ALERT_SEQ.NEXTVAL,?,?,SYSTIMESTAMP)");

alert.setString(1, username);
alert.setString(2, "Multiple Failed Login Attempts");

alert.executeUpdate();

response.sendRedirect("login.jsp?error=attack");

}else if(!username.equals("admin")){

response.sendRedirect("login.jsp?error=unauthorized");

}else{

response.sendRedirect("login.jsp?error=invalid");

}

}

}catch(Exception e){
e.printStackTrace();
}

}

}