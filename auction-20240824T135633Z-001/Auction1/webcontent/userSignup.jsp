<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.Connection, java.sql.DriverManager, java.sql.PreparedStatement, java.sql.ResultSet, java.sql.SQLException" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <link rel="stylesheet" href="css/userSignup.css">
    <title>User Sign up</title>
    <script>
        window.onload = function() {
            document.forms[0].reset(); // Reset the form on page load/refresh
        }
    </script>
</head>
<body>

    <!-- Main Container -->
    <div class="container d-flex justify-content-center align-items-center min-vh-100">

        <!-- Sign Up Container -->
        <div class="row border rounded-5 box-area">

            <!-- Left Box -->
            <div class="col-md-6 rounded-4 d-flex justify-content-center align-items-center flex-column left-box">
                <img src="img/signup.png" class="img-fluid rounded-4" style="height: 500px;">
            </div> 

            <!-- Right Box -->
            <div class="col-md-6 right-box">
                <div class="row align-items-center">
                    <div class="header-text mb-4">
                        <h2 style="text-align:center;">Sign Up</h2>
                    </div>
                    <form action="SignupServlet" method="post">
                        <div class="input-group mb-3">
                            <input type="text" class="form-control form-control-lg bg-light fs-6" name="username" placeholder="Username" required>
                        </div>
                        <div class="input-group mb-3">
                            <input type="email" class="form-control form-control-lg bg-light fs-6" name="email" placeholder="Email address" required>
                        </div>
                        <div class="input-group mb-3">
                            <input type="password" class="form-control form-control-lg bg-light fs-6" name="password" placeholder="Password" required>
                        </div>
                        <div class="input-group mb-3">
                            <input type="password" class="form-control form-control-lg bg-light fs-6" name="confirmPassword" placeholder="Confirm Password" required>
                        </div>
                        <div class="input-group mb-3">
                            <input type="text" class="form-control form-control-lg bg-light fs-6" name="phoneNo" placeholder="Phone Number">
                        </div>
                        <div class="input-group mb-3">
                            <textarea class="form-control form-control-lg bg-light fs-6" name="address" placeholder="Address" rows="3"></textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Select Categories:</label>
                            <div class="row">
                                <%-- Fetch categories from the database --%>
                                <%
                                    String jdbcURL = "jdbc:mysql://localhost:3306/AuctionDB";
                                    String dbUser = "root";
                                    String dbPassword = "";
                                    Connection connection = null;
                                    PreparedStatement statement = null;
                                    ResultSet resultSet = null;

                                    try {
                                        Class.forName("com.mysql.cj.jdbc.Driver");
                                        connection = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
                                        String sql = "SELECT CategoryID, CategoryName FROM Categories";
                                        statement = connection.prepareStatement(sql);
                                        resultSet = statement.executeQuery();

                                        int count = 0;
                                        while (resultSet.next()) {
                                            int categoryID = resultSet.getInt("CategoryID");
                                            String categoryName = resultSet.getString("CategoryName");

                                            if (count % 2 == 0) { // Start a new row every 2 categories
                                %>
                                                <div class="col-md-6">
                                                    <div class="form-check">
                                                        <input class="form-check-input" type="checkbox" name="categories" value="<%= categoryID %>" id="category<%= categoryID %>">
                                                        <label class="form-check-label" for="category<%= categoryID %>">
                                                            <%= categoryName %>
                                                        </label>
                                                    </div>
                                                </div>
                                <%
                                            } else {
                                %>
                                                <div class="col-md-6">
                                                    <div class="form-check">
                                                        <input class="form-check-input" type="checkbox" name="categories" value="<%= categoryID %>" id="category<%= categoryID %>">
                                                        <label class="form-check-label" for="category<%= categoryID %>">
                                                            <%= categoryName %>
                                                        </label>
                                                    </div>
                                                </div>
                                            </div> <!-- Close the row -->
                                            <div class="row"> <!-- Start a new row -->
                                <%
                                            }
                                            count++;
                                        }

                                        if (count % 2 != 0) { // If odd number of categories, close the row
                                %>
                                    </div> <!-- Close the last row -->
                                <%
                                        }
                                    } catch (SQLException | ClassNotFoundException e) {
                                        e.printStackTrace();
                                    } finally {
                                        // Close resources
                                        try {
                                            if (resultSet != null) resultSet.close();
                                            if (statement != null) statement.close();
                                            if (connection != null) connection.close();
                                        } catch (SQLException e) {
                                            e.printStackTrace();
                                        }
                                    }
                                %>
                            </div> <!-- Close the initial row -->
                        </div>
                        
                        <div class="input-group mb-3 mt-3">
                            <button type="submit" class="btn btn-lg btn-primary w-100 fs-6">Sign Up</button>
                        </div>
                    </form>

                    <div class="row">
                        <small>Already have an account? <a href="userLogin.jsp">Login</a></small>
                    </div>
                </div>
            </div> 

        </div>
    </div>

</body>
</html>
