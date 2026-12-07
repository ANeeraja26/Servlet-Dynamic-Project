<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ page import="com.vcube.dao.StudentDAO" %>
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Contact Form</title>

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
                            CONTACT  PAGE
                        </h2>
                        
                        <h1> welcome to <%= session.getAttribute("username") %></h1>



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
