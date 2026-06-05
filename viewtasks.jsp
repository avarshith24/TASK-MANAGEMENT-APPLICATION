<%@ page import="java.sql.*" %>

<html>
<body bgcolor="cyan">
<center>
<h1>View Tasks</h1>
<table border="1">
<tr>
<th>Task ID</th>
<th>Task Name</th>
<th>Description</th>
<th>Priority</th>
<th>Deadline</th>
<th>Status</th>
<th>Assigned To</th>
</tr>

<%
Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/taskdb",
"root",
"root");

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("select * from tasks");

while(rs.next())
{
%>

<tr>
<td><%=rs.getInt("taskid")%></td>
<td><%=rs.getString("taskname")%></td>
<td><%=rs.getString("description")%></td>
<td><%=rs.getString("priority")%></td>
<td><%=rs.getString("deadline")%></td>
<td><%=rs.getString("status")%></td>
<td><%=rs.getInt("assignedto")%></td>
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