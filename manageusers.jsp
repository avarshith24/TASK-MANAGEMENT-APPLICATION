<%@ page import="java.sql.*" %>

<html>
<body bgcolor="cyan">
<center>
<h1>Manage Users</h1>
<table border="1">
<tr>
<th>User ID</th>
<th>Username</th>
<th>Role</th>
</tr>

<%
Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/taskdb",
"root",
"root");

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("select * from users");

while(rs.next())
{
%>

<tr>
<td><%=rs.getInt("userid")%></td>
<td><%=rs.getString("username")%></td>
<td><%=rs.getString("role")%></td>
</tr>

<%
}

rs.close();
st.close();
con.close();
%>

</table>

</center>

</body>
</html>