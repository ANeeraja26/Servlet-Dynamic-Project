package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.StudentDAO;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/DeleteController")
public class DeleteController extends HttpServlet {
	private static final long serialVersionUID = 1L;


	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException,
	IOException {

		 String username=request.getParameter("username");
		 System.out.println(username);

		 StudentDAO sd=new StudentDAO();

		 String status=sd.deleteByUserName(username);

		 if("sucess".equals(status)) {
				//HttpSession session=request.getSession();
				//session.setAttribute("username", username);
				//request.setAttribute("username", username);
				RequestDispatcher rd=request.getRequestDispatcher("home.jsp");
				rd.forward(request, response);
			}
			else {
				RequestDispatcher rd=request.getRequestDispatcher("home.jsp");
				rd.forward(request, response);
			}

	}

}
