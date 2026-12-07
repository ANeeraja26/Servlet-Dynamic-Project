<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ page import="java.util.List, com.vcube.model.StudentModel,java.util.ArrayList,com.vcube.dao.StudentDAO" %>
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Edit Form</title>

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

                <form name="edit" method="post" action="UpdateController" class="form-group" >
                

                    <div class="card-body p-4">

                        <h2 class="text-center mb-4">
                            Edit PAGE
                        </h2>
                        
                        <h1> contact page </h1>
                        <h1> welcome to <%= session.getAttribute("username") %></h1>
                      <a href="./contact.jsp"> contact page</a>
                        
               
              <p>  </p>
              
              <% 
              StudentModel sm= (StudentModel)request.getAttribute("student");
              
              %>
              
              <label>User Name:</label>

            <input type="text"
       name="username"
       value="<%= request.getParameter("username") %>"
       class="form-control" readonly>


              <label>First Name:</label>

           <input type="text"
       name="firstname"
       value="<%= sm.getFirstname() %>"
       class="form-control">


      <label>Last Name:</label>

            <input type="text"
       name="lastname"
       value="<%= sm.getLastname() %>"
       class="form-control">
           
           
           <button type="submit" class="btn btn-success mt-2"> UPDATE </button>
           
           
            		  
            		  
            		  


                    </div>
                    
                    </form>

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