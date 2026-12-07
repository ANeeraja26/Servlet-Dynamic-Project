package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.StudentDAO;
import com.vcube.model.StudentModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebInitParam;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(
		urlPatterns="/StudentController",
		initParams= {
				@WebInitParam(name="coursename",value="java"),

		}
		)


public class StudentController extends HttpServlet {


	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

//		ServletConfig config=getServletConfig();
//		String Coursename=config.getInitParameter("Coursename");
//		System.out.println(Coursename);
//
//		//ServletContext context=getServletContext();
//		//System.out.println(context.getInitParameter("Trainers"));

		System.out.println("Welcome to servlets");

		String username = request.getParameter("username");
        String firstname = request.getParameter("firstname");
        String lastname = request.getParameter("lastname");
        String password = request.getParameter("password");


		System.out.println(username + ":" + firstname + ":" + lastname + ":" + password);

		StudentModel sm = new StudentModel();

		sm.setUsername(username);
		sm.setFirstname(firstname);
		sm.setLastname(lastname);
		sm.setPassword(password);

		StudentDAO sd = new StudentDAO();
//		System.out.println(sm);
	     sd.insertStudent(sm);

            response.sendRedirect(request.getContextPath()
                    + "/login.jsp");


	}


		}
