<%@ page import="java.sql.*" %>

<%
String taskid=request.getParameter("t1");
String status=request.getParameter("t2");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/taskdb","root","root");
PreparedStatement pst=con.prepareStatement("update tasks set status=? where taskid=?");
pst.setString(1,status);
pst.setInt(2,Integer.parseInt(taskid));
int x=pst.executeUpdate();

if(x>0)
{
%>

<script>
alert("Status Updated Successfully");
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