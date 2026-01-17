<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>
</head>
<body>
<form action="add" method="post">
	<h3 style="color: green">${succ}</h3>
	<h3 style="color: red">${error}</h3>
	
    Sid : <input type="text" name="sid" required><br>
    Name: <input type="text" name="name" required><br>
    Email: <input type="email" name="email" required><br>
    Number: <input type="text" name="number" required><br>
    Std: <input type="text" name="std" required><br>
    Address: <input type="text" name="address"><br>
    <input type="submit" value="Add Student">
</form>

<a href="List.jsp">List Student</a>


</body>
</html>