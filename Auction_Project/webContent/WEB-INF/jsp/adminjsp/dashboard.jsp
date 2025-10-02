<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    
    <!-- bootstrap css link -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
     integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    
    <!-- icon library -->
    <script src="https://kit.fontawesome.com/094c1a5071.js" crossorigin="anonymous"></script>
    
    <style>
    /* css for sidebar start */
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');
    
    ::after,
	::before {
	    box-sizing: border-box;
	    margin: 0;
	    padding: 0;
	}
	
	a {
	    text-decoration: none;
	}
	
	li {
	    list-style: none;
	}
	
	h1 {
	    font-weight: 600;
	    font-size: 1.5rem;
	}
	
	body {
	    font-family: 'Poppins', sans-serif;
	}
	
	.wrapper {
	    display: flex;
	}
	
	#sidebar {
	    width: 260px; /* Set the default expanded width */
	    min-width: 260px; /* Set the default expanded width */
	    z-index: 1000;
	    transition: all .25s ease-in-out;
	    background-color: skyblue;
	    display: flex;
	    flex-direction: column;
	    min-height: 100vh;
	}
	
	#sidebar.collapsed {
	    width: 70px; /* Set the collapsed width */
	    min-width: 70px; /* Set the collapsed width */
	}
	
	.toggle-btn {
	    background-color: transparent;
	    cursor: pointer;
	    border: 0;
	    padding: 1rem 1.5rem;
	}
	
	.toggle-btn i {
	    font-size: 1.5rem;
	    color: #FFF;
	}
	
	.sidebar-logo {
	    margin: auto 0;
	}
	
	.sidebar-logo a {
	    color: #FFF;
	    font-size: 1.15rem;
	    font-weight: 600;
	}
	
	#sidebar.collapsed .sidebar-logo,
	#sidebar.collapsed a.sidebar-link span {
	    display: none;
	}
	
	.sidebar-nav {
	    padding: 2rem 0;
	    flex: 1 1 auto;
	}
	
	a.sidebar-link {
	    padding: .625rem 1.625rem;
	    color: #FFF;
	    display: block;
	    font-size: 0.9rem;
	    white-space: nowrap;
	    border-left: 3px solid transparent;
	}
	
	.sidebar-link i {
	    font-size: 1.1rem;
	    margin-right: .75rem;
	}
	
	a.sidebar-link:hover {
	    background-color: rgba(255, 255, 255, .075);
	    border-left: 3px solid #3b7ddd;
	}
	
	.sidebar-item {
	    position: relative;
	}
	
	#sidebar.collapsed .sidebar-item .sidebar-dropdown {
	    position: absolute;
	    top: 0;
	    left: 70px;
	    background-color: #0e2238;
	    padding: 0;
	    min-width: 15rem;
	    display: none;
	}
	
	#sidebar.collapsed .sidebar-item:hover .has-dropdown+.sidebar-dropdown {
	    display: block;
	    max-height: 15em;
	    width: 100%;
	    opacity: 1;
	}
	
	#sidebar:not(.collapsed) .sidebar-link[data-bs-toggle="collapse"]::after {
	    border: solid;
	    border-width: 0 .075rem .075rem 0;
	    content: "";
	    display: inline-block;
	    padding: 2px;
	    position: absolute;
	    right: 1.5rem;
	    top: 1.4rem;
	    transform: rotate(-135deg);
	    transition: all .2s ease-out;
	}
	
	#sidebar:not(.collapsed) .sidebar-link[data-bs-toggle="collapse"].collapsed::after {
	    transform: rotate(45deg);
	    transition: all .2s ease-out;
	}
	
	/* css for sidebar end */
    
    	.wrapper1 {
		    display: flex;
		}
    	
		.main {
		    min-height: 100vh;
		    width: 100%;
		    overflow: auto;
		    transition: all 0.35s ease-in-out;
		    background-color: #DCF2F1;
		}
		
		.box {
		    height: 180px;
		}
		
		.box-small {
		    width: 250px;
		    border: 0px;
		}
		
		.box-small-text {
		    text-align: left;
		    font-size: 18px;
		}
		
		.box-small-count {
		    height: 150px;
		    padding-top: 20px;
		}
		
		.box-icon {
		    font-size: 20px;
		    padding-top: 10px;
		}
    </style>
</head>
<body>
	<div class="wrapper1">
			<div class="wrapper">
		        <aside id="sidebar">
		            <div class="d-flex">
		                <button class="toggle-btn" type="button">
		                    <i class="fa-solid fa-bars"></i>
		                </button>
		                <div class="sidebar-logo">
		                    <a href="#">Online Auction</a>
		                </div>
		            </div>
		            <ul class="sidebar-nav">
		                <li class="sidebar-item">
		                    <a href="#" class="sidebar-link">
		                        <i class="fa-solid fa-user-shield"></i>
		                        <span>Profile</span>
		                    </a>
		                </li>
		                <li class="sidebar-item">
		                    <a href="${pageContext.request.contextPath}/viewDashboard" class="sidebar-link">
		                        <i class="fa-solid fa-tachometer-alt"></i>
		                        <span>Dashboard</span>
		                    </a>
		                </li>
		                <li class="sidebar-item">
		                    <a href="${pageContext.request.contextPath}/viewUsers/1" class="sidebar-link">
		                        <i class="fa-solid fa-user-tie"></i>
		                        <span>User</span>
		                    </a>
		                </li>
		                
		                
		                
		                <li class="sidebar-item">
		                    <a href="${pageContext.request.contextPath}/admin/requestedItems" class="sidebar-link">
		                        <i class="fa-solid fa-user-tie"></i>
		                        <span>request items</span>
		                    </a>
		                </li>
		                
		                
		                
		                
		
		                <div class="text-white"><hr></div>
		
		                <li class="sidebar-item">
		                    <a href="${pageContext.request.contextPath}/viewCategories/1" class="sidebar-link">
		                        <i class="fa-solid fa-tags"></i>
		                        <span>Category</span>
		                    </a>
		                </li>
		
		                <li class="sidebar-item">
		                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
		                        data-bs-target="#auctionsDropdown" aria-expanded="false" aria-controls="auctionsDropdown">
		                        <i class="fa-solid fa-box"></i>
		                        <span>Items</span>
		                    </a>
		                    <ul id="auctionsDropdown" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar">
		                        <li class="sidebar-item">
		                            <a href="${pageContext.request.contextPath}/requestedItems" class="sidebar-link"><i class="fa-solid fa-question-circle"></i>Requested</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="${pageContext.request.contextPath}/acceptedItem" class="sidebar-link"><i class="fa-solid fa-check"></i>Accepted</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-hourglass-half"></i>Ongoing</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-stopwatch"></i>Completed</a>
		                        </li>
		                    </ul>
		                </li>
		
		                <div class="text-white"><hr></div>
		
		                <li class="sidebar-item">
		                    <a href="#" class="sidebar-link collapsed has-dropdown" data-bs-toggle="collapse"
		                        data-bs-target="#historyDropdown" aria-expanded="false" aria-controls="historyDropdown">
		                        <i class="fa-solid fa-gavel"></i>
		                        <span>Auction</span>
		                    </a>
		                    <ul id="historyDropdown" class="sidebar-dropdown list-unstyled collapse" data-bs-parent="#sidebar1">
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-user-tie"></i>Requested Users</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-filter"></i>First Stage</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-hammer"></i>Second Stage</a>
		                        </li>
		                    </ul>
		                </li>
		
		                <div class="text-white"><hr></div>
		
		                <li class="sidebar-item">
		                    <a href="#" class="sidebar-link">
		                        <i class="fa-solid fa-comments"></i>
		                        <span>Feedback</span>
		                    </a>
		                </li>
		            </ul>
		            <div class="sidebar-footer">
		                <a href="#" class="sidebar-link">
		                    <i class="fa-solid fa-sign-out-alt"></i>
		                    <span>Logout</span>
		                </a>
		            </div>
		        </aside>
   			 </div>
   			 
   			 
		<div class="main">
			<div class="container">
                <div class="row d-flex justify-content-center align-items-center" style="height: 80vh;">
                    <div class="col-7 col-sm-6 col-md-4 col-lg-3 box d-flex justify-content-center p-3">
                        <div class="btn box-small" style="background-color: skyblue;">
                            <div class="container">
                                <div class="row">
                                    <div class=" col-10 box-small-text pt-2 ps-1">
                                        <span class="text-white">Requested Items</span>
                                    </div>
                                    <div class="col-2 box-icon">
                                        <span class="text-white"><i class="fa-solid fa-question-circle"></i></span>
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex box-small-count ps-1 text-white"><h2>${counts[0]}</h2></div>
                        </div>
                    </div>
                    <div class="col-7 col-sm-6 col-md-4 col-lg-3 box d-flex justify-content-center p-3">
                        <div class="btn box-small" style="background-color: skyblue;">
                            <div class="container">
                                <div class="row">
                                    <div class=" col-10 box-small-text pt-2 ps-1">
                                        <span class="text-white">Accepted Items</span>
                                    </div>
                                    <div class="col-2 box-icon">
                                        <span class="text-white"><i class="fa-solid fa-check"></i></span>
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex box-small-count ps-1 text-white"><h2>${counts[1]}</h2></div>
                        </div>
                    </div>
                    <div class="col-7 col-sm-6 col-md-4 col-lg-3 box d-flex justify-content-center p-3">
                        <div class="btn box-small" style="background-color: skyblue;">
                            <div class="container">
                                <div class="row">
                                    <div class=" col-10 box-small-text pt-2 ps-1">
                                        <span class="text-white">Ongoing Items</span>
                                    </div>
                                    <div class="col-2 box-icon">
                                        <span class="text-white"><i class="fa-solid fa-hourglass-half"></i></span>
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex box-small-count ps-1 text-white"><h2>${counts[2]}</h2></div>
                        </div>
                    </div>
                    <div class="col-7 col-sm-6 col-md-4 col-lg-3 box d-flex justify-content-center p-3">
                        <div class="btn box-small" style="background-color: skyblue;">
                            <div class="container">
                                <div class="row">
                                    <div class=" col-10 box-small-text pt-2 ps-1">
                                        <span class="text-white">Completed Items</span>
                                    </div>
                                    <div class="col-2 box-icon">
                                        <span class="text-white"><i class="fa-solid fa-stopwatch"></i></span>
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex box-small-count ps-1 text-white"><h2>${counts[3]}</h2></div>
                        </div>
                    </div>
                    <div class="col-7 col-sm-6 col-md-4 col-lg-3 box d-flex justify-content-center p-3">
                        <div class="btn box-small" style="background-color: skyblue;">
                        	<a href="${pageContext.request.contextPath}/viewUsers/1">
                        	<div class="container">
                                <div class="row">
                                    <div class=" col-10 box-small-text pt-2 ps-1">
                                        <span class="text-white">Total Users</span>
                                    </div>
                                    <div class="col-2 box-icon">
                                        <span class="text-white"><i class="fa-solid fa-user-tie"></i></span>
                                    </div>
                               </div>
                            </div>
                            <div class="d-flex box-small-count ps-1 text-white"><h2>${counts[4]}</h2></div>
                        	</a>
                        </div>
                    </div>
                    <div class="col-7 col-sm-6 col-md-4 col-lg-3 box d-flex justify-content-center p-3">
                        <div class="btn box-small" style="background-color: skyblue;">
                            <div class="container">
                                <div class="row">
                                    <div class=" col-10 box-small-text pt-2 ps-1">
                                        <span class="text-white">Requested Users</span>
                                    </div>
                                    <div class="col-2 box-icon">
                                        <span class="text-white"><i class="fa-solid fa-user-tie"></i></span>
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex box-small-count ps-1 text-white"><h2>${counts[5]}</h2></div>
                        </div>
                    </div>
                    <div class="col-7 col-sm-6 col-md-4 col-lg-3 box d-flex justify-content-center p-3">
                        <div class="btn box-small" style="background-color: skyblue;">
                            <div class="container">
                                <div class="row">
                                    <div class=" col-10 box-small-text pt-2 ps-1">
                                        <span class="text-white">Auction History</span>
                                    </div>
                                    <div class="col-2 box-icon">
                                        <span class="text-white"><i class="fa-solid fa-history"></i></span>
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex box-small-count ps-1 text-white"><h2></h2></div>
                        </div>
                    </div>
               </div>
           </div>
		</div>
	</div>
</body>
	<!-- bootstrap js link -->
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
	 integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
	 
	 <script>
            const hamBurger = document.querySelector(".toggle-btn");

            hamBurger.addEventListener("click", function () {
            	document.querySelector("#sidebar").classList.toggle("collapsed");
            });
    </script>
</html>