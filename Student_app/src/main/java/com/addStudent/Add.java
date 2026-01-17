package com.addStudent;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/add")
public class Add extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int sid = Integer.parseInt(req.getParameter("sid"));
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        long mobile = Long.parseLong(req.getParameter("number"));
        String std = req.getParameter("std");
        String address = req.getParameter("address");
        
        try {
        	Class.forName("org.postgresql.Driver");
        	Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/test",
                    "postgres",
                    "root"
                );
        	
        	String insert = "INSERT INTO students (sid, name, email, number, std, address) VALUES (?,?,?,?,?,?)";
        	
        	PreparedStatement ps = con.prepareStatement(insert);
        	
        	ps.setInt(1, sid);
        	ps.setString(2, name);
        	ps.setString(3, email);
        	ps.setLong(4, mobile);
        	ps.setString(5, std);
        	ps.setString(6, address);
        	
        	
        	ps.executeUpdate();
        	
        	ps.close();
        	con.close();
        	
        	RequestDispatcher rd = req.getRequestDispatcher("add_student.jsp");
        	req.setAttribute("succ", "Added Successfully");
        	rd.forward(req, resp);
        	
        }catch(Exception e) {
        	e.printStackTrace();
        	RequestDispatcher rd = req.getRequestDispatcher("add_student.jsp");
			req.setAttribute("error", "Records Already Present");
			rd.forward(req, resp);
        }
	}
}
