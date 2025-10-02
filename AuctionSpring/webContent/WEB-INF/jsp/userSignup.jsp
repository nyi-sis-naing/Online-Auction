<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Sign Up</title>
    <script>
        window.onload = function() {
            document.forms[0].reset(); // Reset the form on page load/refresh
        }
    </script>
    <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;500&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #6dd5ed 0%, #2193b0 100%);
    margin: 0;
    padding: 0;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Main Signup Box Area */
.box-area {
    width: 900px;
    background: rgba(255, 255, 255, 0.3);
    backdrop-filter: blur(10px);
    border-radius: 20px;
    box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.3);
    overflow: hidden;
    margin:20px;
}

/* Left Image Box */
.left-box {
    padding: 0;
    border-radius: 20px 0 0 20px;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Right Form Box */
.right-box {
    padding: 40px;
    border-radius: 0 20px 20px 0;
}

.right-box h2 {
    font-size: 2rem;
    margin-bottom: 20px;
    text-align: center;
}

.input-group {
    margin-bottom: 20px;
}

.form-control {
    background: rgba(255, 255, 255, 0.5);
    border: 1px solid rgba(255, 255, 255, 0.6);
    color: #333;
    border-radius: 10px;
}

.form-control:focus {
    box-shadow: none;
    border-color: #007bff;
}

.btn-primary {
    background-color: #007bff;
    border: none;
    border-radius: 10px;
    transition: background-color 0.3s ease;
}

.btn-primary:hover {
    background-color: #0056b3;
}

.form-check-input {
    margin-top: 0.3rem;
}

.form-check-label {
    margin-left: 10px;
    font-weight: 500;
}

/* Responsive Adjustments */
@media (max-width: 768px) {
    .box-area {
        width: 100%;
        margin: 10px;
    }
    .left-box {
        display: none;
    }
    .right-box {
        border-radius: 20px;
    }
}
    
    </style>
</head>
<body>

    <!-- Main Container -->
    <div class="container d-flex justify-content-center align-items-center min-vh-100">

        <!-- Sign Up Container -->
        <div class="row border rounded-5 box-area">

            <!-- Left Box -->
            <div class="col-md-6 rounded-4 d-flex justify-content-center align-items-center flex-column left-box">
                <img src="${pageContext.request.contextPath}/img/signup.png" class="img-fluid rounded-4" alt="Signup Image">
            </div>  

            <!-- Right Box -->
            <div class="col-md-6 right-box">
                <div class="row align-items-center">
                    <div class="header-text mb-4">
                        <h2 style="text-align:center;">Sign Up</h2>
                    </div>
                    <form action="${pageContext.request.contextPath}/usersignup" method="post">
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
							    <c:forEach var="category" items="${categories}">
							        <div class="col-md-6">
							            <div class="form-check">
							                <input class="form-check-input" type="checkbox" name="categories" value="${category.id}" id="category${category.id}">
							                <label class="form-check-label" for="category${category.id}">
							                    ${category.name}
							                </label>
							            </div>
							        </div>
							    </c:forEach>
							</div>

                        </div>
                        
                        <div class="input-group mb-3 mt-3">
                            <button type="submit" class="btn btn-lg btn-primary w-100 fs-6">Sign Up</button>
                        </div>
                    </form>

                    <div class="row">
                        <small>Already have an account? <a href="${pageContext.request.contextPath}/userLogin.jsp">Login</a></small>
                    </div>
                </div>
            </div> 

        </div>
    </div>

</body>
</html>
