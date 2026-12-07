package com.vcube.controller;

import java.io.IOException;

import com.vcube.dao.StudentDAO;
import com.vcube.model.LoginModel;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/LoginController")
public class LoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;

		@Override
		protected void doPost(HttpServletRequest request, HttpServletResponse response)
				throws ServletException, IOException {

			System.out.println("Hey!!!!! i am login controller");

			String username=request.getParameter("username");
			String password=request.getParameter("password");

			System.out.println("username="+username);
			System.out.println("password="+password);



			LoginModel lm=new LoginModel();
			lm.setUsername(username);
			lm.setPassword(password);


			StudentDAO sd=new StudentDAO();
			String status=sd.getStudent(lm);

			if("sucess".equals(status)) {
				HttpSession session=request.getSession();
				session.setAttribute("username", username);
				//request.setAttribute("username", username);
				RequestDispatcher rd=request.getRequestDispatcher("home.jsp");
				rd.forward(request, response);
			}
			else {
				RequestDispatcher rd=request.getRequestDispatcher("login.jsp");
				rd.forward(request, response);
			}















			//ServletConfig config=getServletConfig();
			//String Coursename=config.getInitParameter("Coursename");
			//System.out.println(Coursename);

			//ServletContext context=getServletContext();
			//System.out.println(context.getInitParameter("Trainers"));

	}

}
