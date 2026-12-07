package com.vcube.dao;

import java.util.List;

import com.vcube.model.LoginModel;
import com.vcube.model.StudentModel;

public interface StudentDAOInterface {

	public String insertStudent(StudentModel sm);

	public String getStudent(LoginModel lm);

	public String login(LoginModel lm);

	public List<StudentModel> getAllStudents();

	public String deleteByUserName(String username);

	public StudentModel getStudentByUsername(String username);

	public String updateStudent(StudentModel sm);
}
