<%@ page import="java.sql.*" %>

<%
String taskid=request.getParameter("t1");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/taskdb","root","root");
PreparedStatement pst=con.prepareStatement("delete from tasks where taskid=?");
pst.setInt(1,Integer.parseInt(taskid));
int x=pst.executeUpdate();
if(x>0)
{
%>

<script>
alert("Task Deleted Successfully");
window.location="viewtasks.jsp";
</script>

<%
}
else
{
%>

<script>
alert("Invalid Task ID");
history.back();
</script>

<%
}

pst.close();
con.close();
%>