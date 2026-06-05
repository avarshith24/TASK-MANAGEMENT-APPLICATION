<html>
<body bgcolor="cyan" style="
background-image:url('images/mycar.jpg');
background-size:cover;
background-position:center;
background-repeat:no-repeat;
background-attachment:fixed;
margin:0;
height:100vh;
">

<center >

<h1 style="color:white;">User Registration</h1>

<form action="registerprocess.jsp">

<table border="1" bgcolor="pink">
<tr>
<th>Role</th>
<td>
<select name="t3">
<option>Employee</option>
<option>Manager</option>
</select>
<tr>
<th>Username</th>
<td><input type="text" name="t1"></td>
</tr>

<tr>
<th>Password</th>
<td><input type="password" name="t2"></td>
</tr>
</td>
</tr>
</table>
<br>
<input type="submit" value="Register">
</form>
</center>
</body>
</html>