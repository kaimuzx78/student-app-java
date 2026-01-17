<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>
</head>
<body>
<h2>Students Details</h2>
<table border="1px">
<tr>
<th>Sid</th>
<th>Name</th>
<th>Email</th>
<th>Number</th>
<th>Std</th>
<th>Address</th>
</tr>


<%

try{
	Class.forName("org.postgresql.Driver");
	
	Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/test","postgres","root");
	
	String fetch = "SELECT * FROM students";
	PreparedStatement ps = con.prepareStatement(fetch);
	ResultSet rs = ps.executeQuery();
	
	while(rs.next()){
%>
<tr>
        <td><%= rs.getInt("sid") %></td>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getLong("number") %></td>
        <td><%= rs.getString("std") %></td>
        <td><%= rs.getString("address") %></td>
	 </tr>
<%
	}
	rs.close();
	ps.close();
	con.close();
	
	
}catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>
</table>
<br>
<a href="add_student.jsp">Add New Student</a>
</body>
</html>