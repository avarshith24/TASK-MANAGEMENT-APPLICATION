<%@ page import="java.sql.*" %>

<%
String role=request.getParameter("t1");
String uname=request.getParameter("t2");
String pwd=request.getParameter("t3");
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/taskdb","root","root");
PreparedStatement pst=con.prepareStatement("select * from users where username=? and password=?");
pst.setString(1,uname);
pst.setString(2,pwd);
ResultSet rs=pst.executeQuery();

if(rs.next())
{
    if(role.equals("Admin"))
    {
        response.sendRedirect("AdminPage.jsp");
    }
    else if(role.equals("Manager"))
    {
        response.sendRedirect("ManagerPage.jsp");
    }
    else
    {
        response.sendRedirect("EmployeePage.jsp");
    }
}
else
{
%>

<script>
alert("Invalid Login");
window.location="index.html";
</script>

<%
}

rs.close();
pst.close();
con.close();
%>