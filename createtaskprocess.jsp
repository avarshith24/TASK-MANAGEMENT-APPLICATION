<%@ page import="java.sql.*" %>

<%
String taskname=request.getParameter("t1");
String description=request.getParameter("t2");
String priority=request.getParameter("t3");
String deadline=request.getParameter("t4");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/taskdb",
"root",
"root");
PreparedStatement pst=con.prepareStatement(
"insert into tasks(taskname,description,priority,deadline,status,assignedto) values(?,?,?,?,?,?)");
pst.setString(1,taskname);
pst.setString(2,description);
pst.setString(3,priority);
pst.setString(4,deadline);
pst.setString(5,"Pending");
pst.setInt(6,0);
int x=pst.executeUpdate();
if(x>0)
{
%>

<script>
alert("Task Created Successfully");
window.location="viewtasks.jsp";
</script>

<%
}
pst.close();
con.close();
%>