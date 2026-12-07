package com.vcube.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.vcube.model.LoginModel;
import com.vcube.model.StudentModel;
import com.vcube.utility.DBConnection;

public class StudentDAO implements StudentDAOInterface {
	Connection con = null;
	String status = "fail";
	DBConnection db = new DBConnection();

	@Override
	public String insertStudent(StudentModel sm) {

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/b72", "root", "root");

			System.out.println("Database connected");

			String sql = "insert into student(username,firstname,lastname, passward) values(?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, sm.getUsername());
			ps.setString(2, sm.getFirstname());
			ps.setString(3, sm.getLastname());
			ps.setString(4, sm.getPassword());

			int row = ps.executeUpdate();
			if (row > 0) {
				status = "sucess";
			} else {

				status = "fail";

			}

			ps.close();
			con.close();

		} catch (Exception e) {

			e.printStackTrace();
		}

		return status;

	}

	@Override
	public String getStudent(LoginModel lm) {
		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/b72", "root", "root");

			System.out.println("Database connected");

			String sql = "SELECT * FROM student WHERE username=? AND passward=?";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, lm.getUsername());
			ps.setString(2, lm.getPassword());

			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				status = "sucess";
			} else {

				status = "fail";

			}
			rs.close();
			ps.close();
			con.close();

		} catch (Exception e) {

			e.printStackTrace();
		}

		return status;

	}

	@Override
	public String login(LoginModel lm) {
		// TODO Auto-generated method stub
		return null;
	}


	@Override
	public List<StudentModel> getAllStudents(){
		List <StudentModel>list=new ArrayList<>();

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/b72", "root", "root");


			String sql = "SELECT * FROM student";

			PreparedStatement ps = con.prepareStatement(sql);



			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				StudentModel sm=new StudentModel();
				sm.setUsername(rs.getString(1));
				sm.setFirstname(rs.getString(2));
				sm.setLastname(rs.getString(3));
				sm.setPassword(rs.getString(4));
				list.add(sm);


			}

		} catch (Exception e) {

			e.printStackTrace();
		}


		return list;
	}


	@Override
	public String deleteByUserName(String username){

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/b72", "root", "root");


			String sql = "delete from student where username=?";

			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, username);



			int n=ps.executeUpdate();
			if(n>0) {
				status="Sucess";


			}

		} catch (Exception e) {

			e.printStackTrace();
		}

		return status;

	}

	@Override
	public StudentModel getStudentByUsername(String username) {

		StudentModel sm=null;

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/b72", "root", "root");


			String sql = "SELECT * FROM student where username=?";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, username);



			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				 sm=new StudentModel();

				sm.setUsername(rs.getString(1));
				sm.setFirstname(rs.getString(2));
				sm.setLastname(rs.getString(3));
				sm.setPassword(rs.getString(4));


			}

		} catch (Exception e) {

			e.printStackTrace();
		}


		return sm;
	}

	@Override
	public String updateStudent(StudentModel sm) {

		try {

			Class.forName("com.mysql.cj.jdbc.Driver");

			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/b72", "root", "root");

			System.out.println("Database connected");

			String sql = "update student set firstname=?, lastname=?, where username=?";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, sm.getFirstname());
			ps.setString(2, sm.getLastname());
			ps.setString(3, sm.getUsername());

			int n = ps.executeUpdate();
			if (n > 0) {
				status = "sucess";
			}





		} catch (Exception e) {

			e.printStackTrace();
		}

		return status;
	}




}
