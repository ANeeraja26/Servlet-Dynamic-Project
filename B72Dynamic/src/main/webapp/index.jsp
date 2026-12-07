
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Index Form</title>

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
                            Registration Form
                        </h2>


                        <!-- ================= FORM ================= -->

                        <form name="registration" method="post" action="StudentController">


                            <!-- Username -->
                            <div class="mb-3">

                                <label
                                    for="username"
                                    class="form-label">

                                    Username

                                </label>

                                <input
                                    type="text"
                                    id="username"
                                    name="username"
                                    class="form-control"
                                    placeholder="Enter username">

                            </div>


                            <!-- First Name -->
                            <div class="mb-3">

                                <label
                                    for="firstname"
                                    class="form-label">

                                    First Name

                                </label>

                                <input
                                    type="text"
                                    id="firstname"
                                    name="firstname"
                                    class="form-control"
                                    placeholder="Enter first name">

                            </div>


                            <!-- Last Name -->
                            <div class="mb-3">

                                <label
                                    for="lastname"
                                    class="form-label">

                                    Last Name

                                </label>

                                <input
                                    type="text"
                                    id="lastname"
                                    name="lastname"
                                    class="form-control"
                                    placeholder="Enter last name">

                            </div>


                            <!-- Password -->
                            <div class="mb-3">

                                <label
                                    for="password"
                                    class="form-label">

                                    Password

                                </label>

                                <input
                                    type="password"
                                    id="password"
                                    name="password"
                                    class="form-control"
                                    placeholder="Enter password">

                            </div>


                            <!-- Confirm Password -->
                            <div class="mb-3">

                                <label
                                    for="confirmPassword"
                                    class="form-label">

                                    Confirm Password

                                </label>

                                <input
                                    type="password"
                                    id="confirmPassword"
                                    name="confirmPassword"
                                    class="form-control"
                                    placeholder="Confirm password">

                            </div>


                            <!-- Submit Button -->
                            <div class="d-grid">

                                <button
                                    type="submit"
                                    class="btn btn-primary">

                                    Submit

                                </button>

                            </div>
                            
                            <div class="d-grid">
                            <a href="./login.jsp"> Already Registered</a>
                            </div>


                        </form>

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
    