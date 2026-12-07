<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ page import="java.util.List, com.vcube.model.StudentModel,java.util.ArrayList,com.vcube.dao.StudentDAO" %>
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Home Form</title>

    <!-- Bootstrap 5 CSS -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

</head>

<body>

    <%@ include file="navbar.jsp" %>
    

    <!-- ================= MAIN CONTENT ================= -->

    <div class="container-fluid mt-5">

        <div class="row">

            <!-- First 3 Columns Empty -->
            <div class="col-md-3">
            </div>


            <!-- Middle 6 Columns -->
            <div class="col-md-6">

                <!-- Form Card -->
                <div class="card shadow">

                    <div class="card-body p-4">

                        <h2 class="text-center mb-4">
                            HOME PAGE
                        </h2>
                        
                        <h1> contact page </h1>
                        <h1> welcome to <%= session.getAttribute("username") %></h1>
                        <label><a  class= "btn btn-warning href="LogoutController"> LOGOUT</a> </label>
                        <a href="./contact.jsp"> contact page</a>
                        
                        <%
                        List<StudentModel> list=new ArrayList<StudentModel>();
                        StudentDAO sd=new StudentDAO();
                       list=  sd.getAllStudents();
                        
                        %>
                        <table class="table table-hover table-striped table-dark">
                        <th> UserName</th>
                        <th> First Name</th>
                        <th> Last Name</th>
                        <th colspan=2> Action</th>
                        
                     <% for(StudentModel s:list){ %>   
                        <tr>
                        <td><%= s.getUsername()%></td>
                         <td><%=s.getFirstname() %> </td>
                         <td><%=s.getLastname() %> </td>
							<td><a href="EditController?username=<%=s.getUsername()%>"> Edit</a> </td>
							<td><a href="DeleteController?username=<%= s.getUsername()%>"
							onclick="return confirm('Are you sure want to delete this student?');">Delete</a>  </td>                                                    
                          
                          
                        </tr>
                        <%} %>
        </table>



                    </div>

                </div>

            </div>


            <!-- Last 3 Columns Empty -->
            <div class="col-md-3">
            </div>

        </div>

    </div>


    <!-- ================= FOOTER ================= -->

    <footer class="bg-dark text-white text-center mt-5 p-3">

        <p class="mb-0">
            © 2026 MyWebsite. All Rights Reserved.
        </p>

    </footer>


    <!-- Bootstrap 5 JavaScript -->

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
    </script>

</body>

</html>






