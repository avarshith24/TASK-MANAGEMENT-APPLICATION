<%@ page import="java.sql.*" %>

<%
String userid=request.getParameter("t1");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/taskdb","root","root");
PreparedStatement pst=con.prepareStatement("delete from users where userid=?");
pst.setInt(1,Integer.parseInt(userid));
int x=pst.executeUpdate();
if(x>0)
{
%>

<script>
alert("User Deleted Successfully");
window.location="manageusers.jsp";
</script>

<%
}
else
{
%>

<script>
alert("Invalid User ID");
history.back();
</script>

<%
}
pst.close();
con.close();
%>