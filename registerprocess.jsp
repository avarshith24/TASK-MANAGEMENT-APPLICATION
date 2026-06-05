<%@ page import="java.sql.*" %>

<%
String uname=request.getParameter("t1");
String pwd=request.getParameter("t2");
String role=request.getParameter("t3");

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/taskdb",
"root",
"root");

PreparedStatement pst=con.prepareStatement(
"insert into users(username,password,role) values(?,?,?)");

pst.setString(1,uname);
pst.setString(2,pwd);
pst.setString(3,role);

int x=pst.executeUpdate();

if(x>0)
{
%>

<script>
alert("Registration Successful");
window.location="index.html";
</script>

<%
}

pst.close();
con.close();
%>