<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bidding History</title>
    
  
  
  
  <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">  

   <!-- icons -->
   <script src="https://unpkg.com/boxicons@2.1.4/dist/boxicons.js"></script>
   <!-- icons -->

   <!---------------Font awesome------------------->
  <script src="https://kit.fontawesome.com/3199f86940.js" crossorigin="anonymous"></script>

   <!---------font family--------->
   <link rel="preconnect" href="https://fonts.googleapis.com">
   <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
   <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700;1,900&display=swap" rel="stylesheet">

	<style>
	@import url('https://fonts.googleapis.com/css2?family=Poppins&display=swap');

:root {
    --color-default: #004f83;
    --color-second: #0067ac;
    --color-white: #fff;
    --color-body: #e4e9f7;
    --color-light: #e0e0e0;
}

* {
    padding: 0%;
    margin: 0%;
    box-sizing: border-box;
    font-family: "Merriweather", serif;

}

/* General Body Styling */
body {
    min-height: 100vh;
    background-color: var(--color-body);
    margin: 0;
}


/* Sidebar Section */
.sidebar {
    min-height: 100vh;
    width: 78px;
    padding: 6px 14px;
    z-index: 99;
    background-color: #0F1035;
    transition: all .5s ease;
    position: fixed;
    top: 0;
    left: 0;
}

.sidebar.open {
    width: 250px;
}

.sidebar .logo_details {
    height: 60px;
    display: flex;
    align-items: center;
    position: relative;
}

.sidebar .logo_details .icon {
    opacity: 0;
    transition: all 0.5s ease;
}

.sidebar .logo_details .logo_name {
    color: var(--color-white);
    font-size: 22px;
    font-weight: 600;
    opacity: 0;
    transition: all .5s ease;
}

.sidebar.open .logo_details .icon,
.sidebar.open .logo_details .logo_name {
    opacity: 1;
}

.sidebar .logo_details #btn {
    position: absolute;
    top: 50%;
    right: 0;
    transform: translateY(-50%);
    font-size: 23px;
    text-align: center;
    cursor: pointer;
    transition: all .5s ease;
}

.sidebar.open .logo_details #btn {
    text-align: right;
}

.sidebar i {
    color: black;
    height: 60px;
    line-height: 60px;
    min-width: 50px;
    font-size: 25px;
    text-align: center;
}
.sidebar a {
    border-radius: 8px;
}

.sidebar .nav-list {
    margin-top: 20px;
    height: 100%;
}

.sidebar li {
    position: relative;
    margin: 8px 0;
    list-style: none;
    margin-bottom: 20px;
}

.sidebar li .tooltip {
    position: absolute;
    top: -20px;
    left: calc(100% + 15px);
    z-index: 3;
    background-color: var(--color-white);
    box-shadow: 0 5px 10px rgba(0, 0, 0, 0.3);
    padding: 6px 14px;
    font-size: 15px;
    font-weight: 400;
    border-radius: 8px;
    white-space: nowrap;
    opacity: 0;
    pointer-events: none;
}

.sidebar li:hover .tooltip {
    opacity: 1;
    pointer-events: auto;
    transition: all 0.4s ease;
    top: 50%;
    transform: translateY(-50%);
}

.sidebar.open li .tooltip {
    display: none;
}

.sidebar input {
    font-size: 15px;
    color: black;
    font-weight: 400;
    outline: none;
    height: 35px;
    width: 35px;
    border: none;
    border-radius: 8px;
    background-color: skyblue;
    transition: all .5s ease;
}

.sidebar input::placeholder {
    color: black;
}

.sidebar.open input {
    width: 100%;
    padding: 0 20px 0 50px;
}

.sidebar .bx-search {
    position: absolute;
    top: 50%;
    left: 0;
    transform: translateY(-50%);
    font-size: 22px;
    background-color: skyblue;
    color:black;
}

.sidebar li a {
    display: flex;
    height: 100%;
    width: 100%;
    align-items: center;
    text-decoration: none;
    background-color: skyblue;
    position: relative;
    transition: all .5s ease;
    z-index: 12;
}

.sidebar li a::after {
    content: "";
    position: absolute;
    width: 100%;
    height: 100%;
    transform: scaleX(0);
    background-color: var(--color-white);
    border-radius: 8px;
    transition: transform 0.3s ease-in-out;
    transform-origin: left;
    z-index: -2;
}

.sidebar li a:hover::after {
    transform: scaleX(1);
    color: black;
}

.sidebar li a .link_name {
    color: black;
    font-size: 15px;
    font-weight: 400;
    white-space: nowrap;
    pointer-events: auto;
    transition: all 0.4s ease;
    pointer-events: none;
    opacity: 0;
}

.sidebar li a:hover .link_name,
.sidebar li a:hover i {
    transition: all 0.5s ease;
    color: var(--color-default)
}

.sidebar.open li a .link_name {
    opacity: 1;
    pointer-events: auto;
}

.sidebar li i {
    height: 35px;
    line-height: 35px;
    font-size: 18px;
    border-radius: 8px;
}

.sidebar li.profile {
    position: fixed;
    height: 60px;
    width: 78px;
    left: 0;
    bottom: -8px;
    padding: 10px 14px;
    overflow: hidden;
    transition: all .5s ease;
}

.sidebar.open li.profile {
    width: 250px;
}

.sidebar .profile .profile_details {
    display: flex;
    align-items: center;
    flex-wrap: nowrap;
}

.sidebar li img {
    height: 45px;
    width: 45px;
    object-fit: cover;
    border-radius: 50%;
    margin-right: 10px;
}

.sidebar li.profile .name,
.sidebar li.profile .designation {
    font-size: 15px;
    font-weight: 400;
    color: var(--color-white);
    white-space: nowrap;
}

.sidebar li.profile .designation {
    font-size: 12px;
}

.sidebar .profile #log_out {
    position: absolute;
    top: 50%;
    right: 0;
    transform: translateY(-50%);
    background-color: var(--color-second);
    width: 100%;
    height: 60px;
    line-height: 60px;
    border-radius: 8px;
    cursor: pointer;
    transition: all 0.5s ease;
}

.sidebar.open .profile #log_out {
    width: 50px;
    background: none;
}
/* Sidebar Section End*/

/* Dashboard Section */
.glass-effect {
    background: rgba(255, 255, 255, 0.2); /* Semi-transparent background */
    border-radius: 10px; /* Rounded corners */
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); /* Soft shadow for depth */
    backdrop-filter: blur(10px); /* Blur effect for glass-like appearance */
    /* border: 1px solid rgba(255, 255, 255, 0.3); Optional border for more definition */
}

.home-section {
    padding: 30px;
    background-color: skyblue;
    transition: margin-left 0.3s;
    margin-bottom: -30px;
    margin-left:75px ;
}

.home-section.full {
    margin-left: 250px; /* When sidebar is in full form */
}
.container {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    gap: 20px;
}
/* Base styles for larger screens */
.profile-card {
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
    background: rgba(255, 255, 255, 0.2); 
    border-radius: 10px; 
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
    backdrop-filter: blur(10px); 
    padding: 20px;
    flex: 0 0 60%;
    min-width: 260px;
}

.profile-pic {
    margin-bottom: 20px;
}

.profile-img {
    width: 200px;
    height: 200px;
    border-radius: 50%;
    object-fit: cover;
}

.profile-details p {
    margin: 5px 0;
    color: #666;
}

.profile-categories {
    margin-top: 20px;
}

.profile-categories ul {
    display: flex;
    list-style: none;
    padding: 0;
    justify-content: center;
    flex-wrap: wrap;
}

.profile-categories ul li {
    margin: 5px;
    padding: 10px 15px;
    background: #f9f9f9;
    border: 1px solid #ddd;
    border-radius: 20px;
    display: flex;
    align-items: center;
    gap: 5px;
}

.profile-categories ul li .icon {
    font-size: 18px;
}

/* Responsive styles for smaller screens */
@media (max-width: 1271px) {
    .profile-card {
        min-width: 650px;
    }
}
@media (max-width: 768px) {
    .profile-card {
        flex: 0 0 80%;
        padding: 15px;
        min-width: 450px;
    }

    .profile-img {
        width: 150px;
        height: 150px;
    }

    .profile-categories ul {
        flex-direction: column;
        align-items: center;
    }

    .profile-categories ul li {
        width: 100%;
        max-width: 250px;
        text-align: center;
    }
}

@media (max-width: 480px) {
    .profile-card {
        flex: 0 0 90%;
        padding: 10px;
        min-width: 250px;
    }

    .profile-img {
        width: 120px;
        height: 120px;
    }

    .profile-categories ul li {
        font-size: 14px;
        padding: 8px 12px;
    }
}

/* Profile Statistics Section */
.profile-statistics {
    background: rgba(255, 255, 255, 0.2); 
    border-radius: 10px; 
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
    backdrop-filter: blur(10px); 
    padding: 20px;
    padding-left: 60px;
    padding-right: 60px;
   
}

.profile-statistics h3 {
    width: 100%;
    font-size: 24px;
    font-weight: 600;
    margin-bottom: 20px;
    color: #0F1035;
}

.stat-card {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex: 1 1 calc(33.33% - 20px); /* 3 cards per row */
    padding: 15px;
    margin-bottom: 15px;
    transition: all 0.3s ease;
    background: transparent !important;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    border: 1.5px solid rgba(0, 0, 0, .125);
}

.stat-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}

.stat-info {
    flex: 1;
}

.stat-title {
    font-size: 18px;
    color: #333;
    margin-bottom: 5px;
}

.stat-value {
    font-size: 20px;
    font-weight: 700;
    color: var(--color-default);
}

.stat-btn {
    background-color: #0F1035 !important;
    color: white !important;
    padding: 10px 20px;
    border: none;
    border-radius: 8px;
    font-size: 14px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.stat-btn:hover {
    background-color: white;
    color: #0F1035;
}

/* Responsive adjustments */
@media (max-width: 1271px) {

    .profile-statistics {
        padding-left: 30px;
        padding-right: 30px;
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        gap: 20px; /* Add some gap between cards */
    }

    .stat-card {
        flex: 1 1 calc(50% - 15px); /* 2 cards per row */
    }
}

@media (max-width: 768px) {
    

    .stat-card {
        flex: 1 1 100%; /* 1 card per row */
    }

    .stat-title {
        font-size: 16px;
    }

    .stat-value {
        font-size: 18px;
    }
}

@media (max-width: 576px) {
    

    .stat-card {
        padding: 10px;
    }

    .stat-btn {
        padding: 8px 16px;
        font-size: 13px !important;
    }

    .stat-title {
        font-size: 14px;
    }

    .stat-value {
        font-size: 16px;
    }
}


/* Suggestion section */
.suggestion-card {
    background: rgba(255, 255, 255, 0.2); 
    border-radius: 10px; 
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
    backdrop-filter: blur(10px); 
    padding: 23px;
    display: flex;
    flex-direction: column;
}

.suggestion-card h3 {
    margin-bottom: 20px;
    font-size: 24px;
    font-weight: 600;
    color: #0F1035;
}

/* Card Container */
.suggestion {
    display: flex;
    flex-wrap: wrap;
    gap: 20px; 
    justify-content: center;
}

/* Card */
.scard {
    max-width: 260px;
    position: relative;
    display: flex;
    flex-direction: column;
    flex: 1 1 calc(25% - 20px); /* 4 cards per row */
    box-sizing: border-box;
    padding: 10px;
    transition: transform 0.3s, box-shadow 0.3s;
    background: transparent !important;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    border: 2px solid rgba(0, 0, 0, .125) !important;
}

.scard:hover {
    transform: translateY(-5px);
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
}

.scard img.trendimg {
    width: 230px;  /* Fixed width */
    height: 230px; /* Fixed height */
    border-radius: 10px;
    margin-bottom: 10px;
}

.viewer-count {
    position: absolute;
    top: 10px;
    left: 10px;
    background-color: rgba(0, 0, 0, 0.5);
    color: #fff;
    padding: 5px 10px;
    border-radius: 4px;
    font-size: 14px;
    display: flex;
    align-items: center;
}

.viewer-count i {
    margin-right: 5px;
}

.scard .info {
    text-align: center;
}

.scard .info h3 {
    margin: 10px 0;
    font-size: 18px;
    color: #333;
}

.scard .bid-now {
    background: #0F1035;
    color: white;
    border: none;
    padding: 10px 15px;
    border-radius: 5px;
    cursor: pointer;
    transition: background 0.3s, color 0.3s, border 0.3s;
}

.scard .bid-now:hover {
    background: #fff;
    color: #0F1035;
    border: 1px solid #0F1035;
}

/* Responsive adjustments */
@media (max-width: 1200px) {
    .scard {
        flex: 1 1 calc(33.33% - 20px); /* 3 cards per row */
    }
}

@media (max-width: 992px) {
    .scard {
        flex: 1 1 calc(50% - 20px); /* 2 cards per row */
    }
}

@media (max-width: 576px) {
    .scard {
        flex: 1 1 100%; /* 1 card per row */
    }
}
	.history-section {
    margin-left: 78px !important;
    padding: 20px;
    transition: all 0.5s ease;

}


.sidebar.open ~ .home-section {
    margin-left: 250px;
}
/* Filters Section */
.filters {
    display: flex;
    align-items: center;
    margin-bottom: 20px;
    margin-top: 20px;
    gap: 10px;
    /* margin-left: 78px !important; */
}

.filters label {
    font-size: 16px;
    color: #333;
    font-weight: bold;
    margin-right: 10px;
}

.filters select {
    padding: 5px 25px;
    border-radius: 8px;
    border: 1px solid #ddd;
    background-color: #f8f8f8;
    color: #333;
    font-size: 16px;
    outline: none;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
    appearance: none;
    cursor: pointer;
}

.filters select:hover {
    border-color: #0F1035;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

.filters select:focus {
    border-color: #0F1035;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
}

/* Adding custom arrow for select dropdown */
.filters select {
    background-image: url('data:image/svg+xml;utf8,<svg fill="%23333" height="24" viewBox="0 0 24 24" width="24" xmlns="http://www.w3.org/2000/svg"><path d="M7 10l5 5 5-5z"/></svg>');
    background-repeat: no-repeat;
    background-position: right 10px center;
    background-size: 16px;
}

.filters select::-ms-expand {
    display: none;
}

/* Bidding List */
.bidding-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
    gap: 30px;
    margin-top: 20px;
    margin-bottom: 50px;
    /* margin-left: 78px !important; */
}

.bid-card {
    display: flex;
    background: rgba(255, 255, 255, 0.2); 
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); 
    backdrop-filter: blur(10px);
    padding: 20px;
    margin: 10px;
    transition: transform 0.3s ease;
}

.bid-card:hover {
    transform: translateY(-3px);
}

.bid-card img {
    width: 150px;
    height: 150px;
    border-radius: 8px;
}

.bid-details {
    margin-left: 20px;
    flex-grow: 1;
}

.bid-details h4 {
    margin-bottom: 10px;
    font-size: 18px;
}

.bid-details p {
    margin: 5px 0;
    color: #333;
}
.bid-info {
    display: flex;
    align-items: center;
}

.bid-label {
    min-width: 70px; /* Adjust this width as necessary */
    display: inline-block;
}

.bid-value {
    flex: 1;
}

.status-won {
    color: green;
}

.status-lost {
    color: red;
}

.view-details {
    background: #0F1035;
    color: #fff;
    border: none;
    padding: 10px 15px;
    border-radius: 5px;
    cursor: pointer;
    transition: background 0.3s ease;
    margin-top: 10px;
}

.view-details:hover {
    background: #fff;
    color: #0F1035;
    border: 1px solid #0F1035;
}

/* Pagination */
.pagination {
    margin-top: 10px;
    display: flex;
    justify-content: center;
}

.pagination button {
    background: #0F1035;
    color: #fff;
    border: none;
    padding: 10px 20px;
    border-radius: 5px;
    margin: 0 5px;
    cursor: pointer;
    transition: background 0.3s ease;
}

.pagination button:hover {
    background: #fff;
    color: #0F1035;
    border: 1px solid #0F1035;
}
#header{
    margin-left: 78px;
}
/* Responsive Adjustments */
@media (max-width: 768px) {
    .history-section {
        margin-left: 78px;
        padding: 10px;
    }
    .filters {
        flex-direction: column;
        align-items: flex-start;
        margin-left:0px;
    }

    .filters select {
        width: 100%; /* Make select full-width on small screens */
    }

    .bidding-list {
        grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); /* Further adjust grid for smaller screens */
    }

    .bid-card {
        flex-direction: column;
        padding: 15px;
    }

    .view-details {
        width: 100%; /* Make button full-width on small screens */
    }
    .bid-card img {
        margin-left: 40px;
        margin-bottom: 10px;
    }

}
	</style>
</head>
<body style="background-color: skyblue;">
    <!-----------Sidebar Section----------->
<div class="sidebar">
    <div class="logo_details">
        <div class="logo_name">
            <a href="home.html" style="text-decoration: none; color:white;">
                <i class='bx bx-left-arrow-alt' style="color: white;"></i>Home
            </a>
        </div>     
        <i class="bx bx-menu" id="btn" style="color: #fff;"></i>
    </div>
    <ul class="nav-list">
        <li>
            <a href="userprofile.html">
                <i class="bx bx-grid-alt"></i>
                <span class="link_name">Dashboard</span>
            </a>
            <span class="tooltip">Dashboard</span>
        </li>
        <li>
            <a href="currentbid.html">
                <i class="bx bx-cart-alt"></i>
                <span class="link_name">Current Bids</span>
            </a>
            <span class="tooltip">Current Bids</span>
        </li>
        <li>
            <a href="sellanitem.html">
                <i class='bx bx-purchase-tag-alt'></i>
                <span class="link_name">Sell an Item</span>
            </a>
            <span class="tooltip">Sell an Item</span>
        </li>
        <li>
            <a href="biddingHistory.html" style="background-color: #fff !important;">
                <i class='bx bx-history'></i>
                <span class="link_name">Bidding History</span>
            </a>
            <span class="tooltip">Bidding History</span>
        </li>
        <li>
            <a href="sellingHistory.html">
                <i class="bx bx-folder"></i>
                <span class="link_name">Selling History</span>
            </a>
            <span class="tooltip">Selling History</span>
        </li>
        <li>
            <a href="editprofile.html" >
                <i class='bx bx-edit-alt'></i>
                <span class="link_name">Edit Profile</span>
            </a>
            <span class="tooltip">Edit Profile</span>
        </li>
        <li class="profile" style="margin-bottom: 10px;">
            <div class="profile_details">
                <img src="img/user.webp" alt="profile image">
                <div class="profile_content">
                    <div class="name">Ye Yint Aung</div>
                </div>
            </div>
            <i class="bx bx-log-out" id="log_out" style="color: #fff;"></i>
        </li>
    </ul>
</div>
<!-----------Sidebar Section End----------->
    <!-- Main Content Section -->
    <div class="home-section" >
        <div class="historycontainer" >
            <h2 >Bidding History</h2>
            <!-- Filters (optional) -->
            <div class="filters">
                <label for="filterStatus">Status:</label>
                <select id="filterStatus"> 
                    <option value="all">All</option>
                    <option value="won">Won</option>
                    <option value="lost">Lost</option>
                </select>
            </div>
            <!-- Bidding List -->
            <div class="bidding-list">
                <!-- Example bidding history item -->
                <div class="bid-card"  data-status="won">
                    <img src="img/jewelry1.png" alt="Item Image">
                    <div class="bid-details">
                        <h4>Jewelry1</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-won">: Won</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>  
                <div class="bid-card"  data-status="won">
                    <img src="img/jewelry2.png" alt="Item Image">
                    <div class="bid-details">
                        <h4>Jewelry2</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-won">: Won</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>  
                <div class="bid-card"  data-status="lost">
                    <img src="img/jewelry3.png" alt="Item Image">
                    <div class="bid-details">
                        <h4>Jewelry3</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-lost">: Lost</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>  
                <div class="bid-card"  data-status="lost">
                    <img src="img/jewelry4.png" alt="Item Image">
                    <div class="bid-details">
                        <h4>Jewelry4</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-lost">: Lost</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>                
                <div class="bid-card"  data-status="lost">
                    <img src="img/other1.jpg" alt="Item Image">
                    <div class="bid-details">
                        <h4>Other1</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-lost">: Lost</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>  
                <div class="bid-card" data-status="won">
                    <img src="img/other2.jpg" alt="Item Image">
                    <div class="bid-details">
                        <h4>Other2</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-won">: Won</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>  
                <div class="bid-card" data-status="won">
                    <img src="img/other3.jpg" alt="Item Image">
                    <div class="bid-details">
                        <h4>Other3</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-won">: Won</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>  
                <div class="bid-card" data-status="won">
                    <img src="img/other4.jpeg" alt="Item Image">
                    <div class="bid-details">
                        <h4>Other4</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-won">: Won</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>  
                <div class="bid-card" data-status="lost">
                    <img src="img/other4.jpg" alt="Item Image">
                    <div class="bid-details">
                        <h4>Other5</h4>
                        <p class="bid-info"><i class="fa-solid fa-calendar-days"></i>&nbsp;&nbsp; <span class="bid-label">Date</span> <span class="bid-value">: 2024-07-20</span></p>
                        <p class="bid-info"><i class="fa-solid fa-sack-dollar"></i>&nbsp;&nbsp; <span class="bid-label">Amount</span> <span class="bid-value">: $250</span></p>
                        <p class="bid-info"><i class="fa-solid fa-gavel"></i>&nbsp;&nbsp; <span class="bid-label">Status</span> <span class="bid-value status-lost">: Lost</span></p>
                        <button class="view-details">View Details</button>
                    </div>
                </div>  
                <!-- Repeat for each bidding item -->
            </div>
            <!-- Pagination -->
            <div class="pagination">
                <button id="prev-btn">&laquo; Previous</button>
                <button id="next-btn">Next &raquo;</button>
            </div>
        </div>
    </div>
<script>
document.addEventListener("DOMContentLoaded", function () {
	  
    const sidebar = document.querySelector(".sidebar");
    const closeBtn = document.querySelector("#btn");
    const searchBtn = document.querySelector(".bx-search");
    const homeSection = document.getElementById("home-section");
    
    function adjustMarginLeft() {
        if (sidebar.classList.contains("open")) {
            homeSection.classList.add("full");
        } else {
            homeSection.classList.remove("full");
        }
    }

    closeBtn.addEventListener("click", function () {
        sidebar.classList.toggle("open");
        adjustMarginLeft();
        menuBtnChange();
    });
    
    searchBtn.addEventListener("click", function () {
        sidebar.classList.toggle("open");
        adjustMarginLeft();
        menuBtnChange();
    });

    function menuBtnChange() {
        if (sidebar.classList.contains("open")) {
            closeBtn.classList.replace("bx-menu", "bx-menu-alt-right");
        } else {
            closeBtn.classList.replace("bx-menu-alt-right", "bx-menu");
        }
    }

    // Initialize the correct margin-left on page load
    adjustMarginLeft();
});
document.addEventListener('DOMContentLoaded', function() {
    const urlParams = new URLSearchParams(window.location.search);
    const filter = urlParams.get('filter');
    const filterSelect = document.getElementById('filterStatus');
    const cards = Array.from(document.querySelectorAll('.bid-card'));
    let filteredCards = [];
    let itemsPerPage = 6;
    let currentPage = 1;

    // Function to filter cards based on the status
    function filterCards(status) {
        filteredCards = cards.filter(card => {
            return status === 'all' || card.getAttribute('data-status') === status;
        });
    }

    // Function to show the cards for a specific page
    function showPage(page) {
        const start = (page - 1) * itemsPerPage;
        const end = start + itemsPerPage;

        cards.forEach(card => {
            card.style.display = 'none';
        });

        filteredCards.slice(start, end).forEach(card => {
            card.style.display = 'flex';
        });
    }

    // Function to update the pagination display
    function updatePagination() {
        const totalPages = Math.ceil(filteredCards.length / itemsPerPage);
        currentPage = Math.min(Math.max(1, currentPage), totalPages);
        showPage(currentPage);
    }

    // Set the initial filter based on the URL parameter
    if (filter) {
        filterSelect.value = filter;
    }

    // Initial filtering and pagination update
    filterCards(filterSelect.value);
    updatePagination();

    // Update the cards displayed when the filter changes
    filterSelect.addEventListener('change', function() {
        filterCards(this.value);
        currentPage = 1; // Reset to the first page after filtering
        updatePagination();
    });

    // Handle pagination controls
    document.getElementById('next-btn').addEventListener('click', function() {
        if (currentPage * itemsPerPage < filteredCards.length) {
            currentPage++;
            updatePagination();
        }
    });

    document.getElementById('prev-btn').addEventListener('click', function() {
        if (currentPage > 1) {
            currentPage--;
            updatePagination();
        }
    });
});

</script>
</body>
</html>
