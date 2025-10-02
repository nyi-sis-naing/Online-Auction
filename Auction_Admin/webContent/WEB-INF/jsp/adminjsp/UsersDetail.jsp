<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Detail</title>
    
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
		
	.accordion-button:focus,
	.accordion-button.collapsed:focus,
	.accordion-button:not(.collapsed):focus {
	    box-shadow: none;
	    border: none;
	    outline: none;
	}
	.accordion-button:not(.collapsed) {
	    border: none;
	    box-shadow: none;
	}
	.accordion-button {
	    border: none;
	    box-shadow: none;
	    outline: none;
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
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-question-circle"></i>Requested</a>
		                        </li>
		                        <li class="sidebar-item">
		                            <a href="#" class="sidebar-link"><i class="fa-solid fa-check"></i>Accepted</a>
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
   		 		<div class="container my-5">
                <div class="row d-flex justify-content-center">
                    <div class="col-12 col-md-11 col-lg-10">
                        <div class="card custom-card shadow-md border-0">
                            <div class="card-body">
                            	<a href="javascript:history.go(-1)"><span class="text-muted ms-2 fs-5"><i class="fa-solid fa-arrow-left"></i></span></a>
                                <h5 class="card-title text-center text-muted fw-bold">User Detail Information</h5>
                                <hr>
                                <div class="table-responsive">
                                    <table class="table table-borderless custom-table">
                                        <tbody>
                                            <tr>
                                                <th scope="row" class="text-muted">UserID</th>
                                                <td class="text-muted">${userEach.userID}</td>
                                            </tr>
                                            <tr>
                                                <th scope="row" class="text-muted">UserName</th>
                                                <td class="text-muted">${userEach.userName}</td>
                                            </tr>
                                            <tr>
                                                <th scope="row" class="text-muted">E-mail</th>
                                                <td class="text-muted">${userEach.email}</td>
                                            </tr>
                                            <tr>
                                                <th scope="row" class="text-muted">Phone</th>
                                                <td class="text-muted">${userEach.phoneNo}</td>
                                            </tr>
                                            <tr>
                                                <th scope="row" class="text-muted">Address</th>
                                                <td class="text-muted">${userEach.address}</td>
                                            </tr>
                                            <tr>
                                                <th scope="row" class="text-muted">Interests</th>
                                                <td class="text-muted">${userEach.interests}</td>
                                            </tr>
                                            <tr>
                                                <th scope="row" class="text-muted">Registration Date</th>
                                                <td class="text-muted">${userEach.regDate}</td>
                                            </tr>
                                            <tr>
											    <td colspan="2">
											        <div class="accordion accordion-flush" id="accordionFlushExample1">
											            <div class="accordion-item">
											                <h2 class="accordion-header" id="flush-headingOne1">
											                    <button class="bg-white accordion-button collapsed ps-0 paiticipated_auctions" type="button" data-bs-toggle="collapse" data-bs-target="#flush-collapseOne1" aria-expanded="false" aria-controls="flush-collapseOne1">
											                        <b class="text-muted">Sold out Items</b>
											                    </button>
											                </h2>
											                <div id="flush-collapseOne1" class="accordion-collapse collapse" aria-labelledby="flush-headingOne1" data-bs-parent="#accordionFlushExample1">
											                    <div class="accordion-body">
											                        <div class="my-3">
											                            <div class="row">
											                                <div class="col-12">
											                                    <div class="table-responsive-lg">
											                                        <table class="table table-hover table-striped">
											                                            <thead class="thead-dark">
											                                                <tr>
											                                                    <th scope="col"  style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Item ID</div>
											                                                    </th>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Item Name</div>
											                                                    </th>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Initial Price</div>
											                                                    </th>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Winning Price</div>
											                                                    </th>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">End Date+Time</div>
											                                                    </th>
											                                                </tr>
											                                            </thead>
											                                            <tbody>
											                                                <c:if test="${not empty items}">
											                                                    <c:forEach var="item" items="${items}">
											                                                        <tr>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${item.itemID}</div>
											                                                            </td>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${item.itemName}</div>
											                                                            </td>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">$${item.initialPrice}</div>
											                                                            </td>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">$${item.winningPrice}</div>
											                                                            </td>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${item.endDateTime}</div>
											                                                            </td>
											                                                        </tr>
											                                                    </c:forEach>
											                                                </c:if>
											                                                <c:if test="${empty items}">
											                                                    <tr>
											                                                        <td colspan="5" class="text-muted text-center">No Items</td>
											                                                    </tr>
											                                                </c:if>
											                                            </tbody>
											                                        </table>
											                                    </div>
											                                </div>
											                            </div>
											                        </div>
											                    </div>
											                </div>
											            </div>
											        </div>
											    </td>
											</tr>
											<tr>
											    <td colspan="2">
											        <div class="accordion accordion-flush" id="accordionFlushExample2">
											            <div class="accordion-item">
											                <h2 class="accordion-header" id="flush-headingOne2">
											                    <button class="bg-white accordion-button collapsed ps-0 paiticipated_auctions" type="button" data-bs-toggle="collapse" data-bs-target="#flush-collapseOne2" aria-expanded="false" aria-controls="flush-collapseOne2">
											                        <b class="text-muted">Participated Auctions</b>
											                    </button>
											                </h2>
											                <div id="flush-collapseOne2" class="accordion-collapse collapse" aria-labelledby="flush-headingOne2" data-bs-parent="#accordionFlushExample2">
											                    <div class="accordion-body">
											                        <div class="my-3">
											                            <div class="row">
											                                <div class="col-12">
											                                    <div class="table-responsive-lg">
											                                        <table class="table table-hover">
											                                            <thead class="thead-dark">
											                                                <tr>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Item ID</div>
											                                                    </th>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Item Name</div>
											                                                    </th>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Highest Bid</div>
											                                                    </th>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Winning Price</div>
											                                                    </th>
											                                                    <th scope="col" style="background-color: #b7f2ef;">
											                                                        <div class="px-lg-2 py-lg-1 text-muted">Auction Date+Time</div>
											                                                    </th>
											                                                </tr>
											                                            </thead>
											                                            <tbody>
											                                                <c:if test="${not empty secondStageRecords}">
											                                                    <c:forEach var="secondStageRecord" items="${secondStageRecords}">
											                                                        <tr>
											                                                            <td scope="col" style="<c:if test='${secondStageRecord.currentBid == secondStageRecord.winningPrice}'>background-color:#DCF2F1;</c:if>">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${secondStageRecord.itemID}</div>
											                                                            </td>
											                                                            <td scope="col" style="<c:if test='${secondStageRecord.currentBid == secondStageRecord.winningPrice}'>background-color:#DCF2F1;</c:if>">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${secondStageRecord.itemName}</div>
											                                                            </td>
											                                                            <td scope="col" style="<c:if test='${secondStageRecord.currentBid == secondStageRecord.winningPrice}'>background-color:#DCF2F1;</c:if>">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">$${secondStageRecord.currentBid} (Second Stage)</div>
											                                                            </td>
											                                                            <td scope="col" style="<c:if test='${secondStageRecord.currentBid == secondStageRecord.winningPrice}'>background-color:#DCF2F1;</c:if>">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">$${secondStageRecord.winningPrice}</div>
											                                                            </td>
											                                                            <td scope="col" style="<c:if test='${secondStageRecord.currentBid == secondStageRecord.winningPrice}'>background-color:#DCF2F1;</c:if>">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${secondStageRecord.bidDateTime}</div>
											                                                            </td>
											                                                        </tr>
											                                                    </c:forEach>
											                                                </c:if>
											                                                <c:if test="${not empty firstStageRecords}">
											                                                    <c:forEach var="firstStageRecord" items="${firstStageRecords}">
											                                                        <tr>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${firstStageRecord.itemID}</div>
											                                                            </td>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${firstStageRecord.itemName}</div>
											                                                            </td>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">$${firstStageRecord.currentBid} (First Stage)</div>
											                                                            </td>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">$${firstStageRecord.winningPrice}</div>
											                                                            </td>
											                                                            <td scope="col">
											                                                                <div class="px-lg-2 py-lg-1 text-muted">${firstStageRecord.bidDateTime}</div>
											                                                            </td>
											                                                        </tr>
											                                                    </c:forEach>
											                                                </c:if>
											                                                <c:if test="${empty secondStageRecords and empty firstStageRecords}">
											                                                    <tr>
											                                                        <td colspan="5" class="text-muted text-center">No Participated Auctions</td>
											                                                    </tr>
											                                                </c:if>
											                                            </tbody>
											                                        </table>
											                                    </div>
											                                </div>
											                            </div>
											                        </div>
											                    </div>
											                </div>
											            </div>
											        </div>
											    </td>
											</tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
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