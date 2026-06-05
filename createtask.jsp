<html>
<body bgcolor="cyan">
<center>
<h1>Create Task</h1>
<form action="createtaskprocess.jsp">
<table border="1" bgcolor="pink">
<tr>
<th>Task Name</th>
<td><input type="text" name="t1"></td>
</tr>
<tr>
<th>Description</th>
<td><textarea name="t2"></textarea></td>
</tr>
<tr>
<th>Priority</th>
<td>
<select name="t3">
<option>High</option>
<option>Medium</option>
<option>Low</option>
</select>
</td>
</tr>
<tr>
<th>Deadline</th>
<td><input type="date" name="t4"></td>
</tr>
</table>
<br>
<input type="submit" value="Create Task">
</form>
</center>	
</body>
</html>