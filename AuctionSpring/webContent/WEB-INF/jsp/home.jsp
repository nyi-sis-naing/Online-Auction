<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Auctionmate</title>
    <link rel="stylesheet" href="css/style.css">
    <script defer src="js/homeScript.js"></script>
    <!---------------Font awesome------------------->
    <script src="https://kit.fontawesome.com/3199f86940.js" crossorigin="anonymous"></script>
    
    
    
    <!-- icons -->
    <script src="https://unpkg.com/boxicons@2.1.4/dist/boxicons.js"></script>
    <!-- icons -->

    <!---------font family--------->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700;1,900&display=swap" rel="stylesheet">

	<style>
	*{
    margin: 0;
    padding: 0;
    font-family: "Merriweather", serif;
}
body{
    background-color: #DCF2F1 !important;
}
/* navbar top */
.navbar-top{
    width: 100%;
    height: 10vh;
    display: flex;
    align-items: center;
    text-align: center;
    justify-content: space-between;
}

.logo h3{
    font-weight: bold;
}
form {
  display: flex;
  border: 1px solid #ccc;
  border-radius: 20px;
  overflow: hidden;
}

.searchInput {
  border: none;
  padding: 10px;
  outline: none;
  width: 300px;
}

#searchbut {
  border: none;
  background-color: skyblue;
  color: black;
  padding: 10px;
  cursor: pointer;
}

#searchbut:hover {
  background-color: #ddd;
}

.searchInput::placeholder {
  color: #888;
}

#searchbut i {
  color: #0F1035;
}

#searchbut:hover i {
  color: #0F1035;
}


/* navbar top */

/* navbar bottom */
#navbar-color{
    background-color:skyblue;
}
.navbar-nav{
    margin: auto;
    padding: px;
}
.nav-link{
    margin-left: 70px;
    font-weight: bold;
    color: #0F1035;
    transition: 0.5s ease;
    cursor: pointer;
}
.nav-link:hover{
    color:#f0f0f0;
}

.search {
  display: flex;
  justify-content: center;
  align-items: center;
}

form {
  display: flex;
  border: 1px solid #ccc;
  border-radius: 20px;
  overflow: hidden;
}

.searchInput {
  border: none;
  padding: 10px;
  outline: none;
  width: 300px;
}

#searchbut {
  border: none;
  background-color: skyblue;
  color: black;
  padding: 10px;
  cursor: pointer;
}

#searchbut:hover {
  background-color: #ddd;
}

.searchInput::placeholder {
  color: #888;
}

#searchbut i {
  color: #0F1035;
}

#searchbut:hover i {
  color: #0F1035;
}
/* Responsive styles */
@media screen and (max-width: 768px) {
  .searchInput {
    width: 80%;
  }

  #searchbut {
    width: 20%;
  }
}

@media screen and (max-width: 510px) {
  .logo h3 {
    font-size: 20px;
  }

  .searchInput {
    width: 80%;
  }

  #searchbut {
    width: 20%;
  }
}
.login-btn {
    border-radius: 10px;
    background-color: #f0f0f0;
    color:#0F1035;
    padding: 10px 10px;
    font-weight: bold;
    text-transform: uppercase;
    transition: background-color 0.3s, border 0.3s, box-shadow 0.3s, transform 0.3s;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.login-btn:hover {
    border: 1px solid #f0f0f0;
    background-color: skyblue;
    color: #0F1035;
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
    transform: scale(1.00);
}
/* navbar */
/* home page content */
.home-content  {
    padding-top: 20px;
    padding-bottom: 40px;
}

.home-content .btn-group .btn {
    margin-right: 10px;
}

.home-content .stats {
    margin: 50px auto;
    display: flex;
    flex-wrap: wrap;
    gap: 15px;
}

.home-content .stats span {
    background: #f0f0f0;
    padding: 17px 20px;
    border-radius: 10px;
    font-weight: bold;
    background-color: white;
}
.des{
    margin: 50px auto;
    color: #0F1035;
}
.subDes{
    margin: 30px 0px;
    font-size: 15px;
    font-family: "Roboto", sans-serif;
}
.explore{
    border-radius: 20px;
    background-color: skyblue;
    color:#0F1035;
    padding: 10px 20px;
    font-weight: bold;
    text-transform: uppercase;
    transition: background-color 0.3s, border 0.3s, box-shadow 0.3s, transform 0.3s;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}
.explore:hover{
    border: 1px solid skyblue;
    background-color: #f0f0f0;
    color: #0F1035;
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
    transform: scale(1.05);
}
@media screen and (max-width: 768px) {
    .home-content .btn-group {
        flex-direction: column;
    }

    .home-content .btn-group .btn {
        margin-bottom: 10px;
    }

    .home-content .stats {
        flex-direction: column;
    }
    .des{
        font-size: 30px;
    }
    .login-btn {
      padding: 10px 15px !important;
  }
}
/* home page content */

/* trending section */
.trending {
    padding: 20px;
    background-color: skyblue;
}
.trending-auctions{
    width: 80%;
    margin: 30px auto;
}
.trending-auctions .header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}
.cards {
    display: flex;
    gap: 60px;
    flex-wrap: wrap;
}
.card {
    position: relative;
    background: transparent !important;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}
.trendimg {
    width: 250px;
    height: 250px;
    display: block;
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
.info {
    padding: 15px;
}
.info h3 {
    margin: 0;
    font-size: 18px;
    color: #0F1035;
}
.end-label {
    margin: 5px 0 0;
    font-size: 14px;
    color: #666;
}
.time {
    margin: 0;
    font-size: 14px;
    color: #333;
}
.bid-now {
  margin-top: 10px;
  background-color: #0F1035;
  color: #fff;
  border: none;
  padding: 10px 15px;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
  position: absolute;
  right: 15px;
  bottom: 15px;
  transition: background-color 0.3s, color 0.3s, transform 0.3s;
  overflow: hidden;
}

.bid-now:hover {
  background-color: #ddd;
  color: #0F1035;
  transform: scale(1.05);
}

.bid-now::after {
  background-color: #ddd;
  border: 1px solid #ddd;
  content: "";
  display: block;
  height: 109%;
  left: 0;
  position: absolute;
  top: 0;
  transform: translate(-100%) rotate(-35deg);
  transform-origin: top left;
  transition: var(--transition-delay) transform;
  width: 100%;
  will-change: transform;
  z-index: -1;
}

.bid-now:hover::after {
  transform: translate(0) rotate(-10deg);
}
/* trending section */

/* auction categories */
.category {
  padding: 10px;
  background-color: skyblue;
  padding-bottom: 30px;
}
.auction-categories {
  width: 80%;
  margin: 30px auto;
}

.header-container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.category-title {
  color: #0F1035;
  margin: 0;
}

.nav-buttons {
  display: flex;
  align-items: center;
}

.nav-button {
  background-color: #fff;
  border: 1px solid #0F1035;
  border-radius: 4px;
  color: #0F1035;
  cursor: pointer;
  font-size: 20px;
  height: 40px;
  width: 40px;
  transition: background-color 0.3s, color 0.3s;
  display: flex;
  justify-content: center;
  align-items: center;
  margin-left: 5px;
}

.nav-button:hover {
  background-color: #0F1035;
  color: #fff;
}

#next {
  background-color: #0F1035;
  color: #fff;
}

#next:hover {
  background-color: #fff;
  color: #0F1035;
}

.categories {
  display: flex;
  gap: 25px;
  overflow: hidden;
  flex-wrap: nowrap;
  transition: transform 0.5s ease;
}

.category-card {
  background-color: transparent;
  border: 1px solid #0F1035;
  border-radius: 8px;
  padding: 10px;
  width: calc(33.333% - 20px);
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
  text-align: center;
  flex-shrink: 0;
  transition: transform 0.3s;
}

.category-images {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 10px;
  margin-bottom: 10px;
}

.category-images img {
  width: 100%;
  height: 150px;
  border-radius: 4px;
  border: 1px solid #ddd;
}

.category-card h3 {
  font-size: 18px;
  color: #0F1035;
  margin: 10px 0;
}

.category-card p {
  font-size: 14px;
  color: #666;
  margin: 5px 0;
}

.explore-button {
  background-color: #0F1035;
  color: #fff;
  border: 1px solid #0F1035;
  border-radius: 4px;
  font-weight: 490;
  padding: 10px 20px;
  cursor: pointer;
  display: inline-block;
  font-size: 14px;
  text-align: center;
  transition: background-color 0.3s, color 0.3s, transform 0.3s;
  position: relative;
  overflow: hidden;
}

.btn-animated {
  --transition-delay: 0.25s;
  will-change: transform;
  z-index: 0;
}

.btn-animated::after {
  background-color: #ddd;
  border: 1px solid #ddd;
  content: "";
  display: block;
  height: 109%;
  left: 0;
  position: absolute;
  top: 0;
  transform: translate(-100%) rotate(-35deg);
  transform-origin: top left;
  transition: var(--transition-delay) transform;
  width: 100%;
  will-change: transform;
  z-index: -1;
}

.explore-button:hover {
  background-color: #ddd;
  color: #0F1035;
  transform: scale(1.05);
}

.explore-button:hover::after {
  transform: translate(0) rotate(-10deg);
}

@media screen and (max-width: 768px) {
  .category-card {
    width: calc(50% - 20px);
  }
}

@media screen and (max-width: 510px) {
  .category-card {
    width: calc(100% - 20px);
  }
}

/*How it works*/
  .how-it-works {
    text-align: center;
    padding: 50px 20px;
  }
  
  .section-title {
    color: #0F1035;
    margin-bottom: 50px;
  }
  
  .steps-container {
    display: flex;
    justify-content: space-evenly;
    flex-wrap: wrap;
    gap: 20px;
  }
  
  .step-card {
    background-color: #fff;
    border-radius: 15px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    padding: 20px;
    width: 300px;
    text-align: center;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
  }
  
  .step-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
  }
  
  .step-number {
    display: block;
    font-size: 14px;
    color: #666;
    margin-bottom: 10px;
  }
  
  .step-image {
    width: 160px;
    height: 150px;
    margin-bottom: 20px;
  }
  
  .step-title {
    font-size: 20px;
    color: #0F1035;
    margin-bottom: 10px;
  }
  
  .step-description {
    font-size: 14px;
    color: #666;
  }

  /* Advertisement Section */
.advertisement {
  padding: 50px 20px;
  border-radius: 15px;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
}

.ad-container {
  display: flex;
  align-items: center;
  justify-content: center;
  max-width: 1200px;
  width: 100%;
  background: #fff;
  border-radius: 15px;
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  padding: 10px;
}

.ad-image {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: center;
}

.ad-image img {
  width: 60%;
  height: auto;
  border-radius: 10px;
}

.ad-text {
  flex: 1;
  padding: 20px;
  text-align: left;
}

.section-subtitle {
  font-size: 18px;
  color: #d69e2e;
  margin-bottom: 10px;
  text-transform: uppercase;
}

.ad-title {
  font-size: 36px;
  font-weight: bold;
  color: #333;
  line-height: 1.2;
}

@media (max-width: 768px) {
  .ad-container {
    flex-direction: column;
    text-align: center;
  }

  .ad-image,
  .ad-text {
    margin: 20px 0;
  }
}

  /*Footer Section*/
  .footer {
    background-color: skyblue;
    color: #0F1035;
    padding: 40px 20px;
    font-family: Arial, sans-serif;
  }
  
  .footer-container {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
  }
  
  .footer-column {
    flex: 1;
    min-width: 200px;
    margin: 10px 20px;
  }
  
  .footer-title {
    color: #333;
    margin-bottom: 20px;
  }
  
  .footer-links {
    list-style: none;
    padding: 0;
   
  }
  
  .footer-links li {
    margin-bottom: 10px;
  }
  
  .footer-links a {
    color: #0F1035;
    text-decoration: none;
    font-family: "Roboto", sans-serif;
    font-size: 18px;
  }
  
  .footer-links a:hover {
    text-decoration: underline;
  }
  
  .social-icons {
    display: flex;
    gap: 10px;
    font-size: 25px;
  }
  
  .social-icon a {
    text-decoration: none;
  }
  
  .footer-bottom {
    text-align: center;
    border-top: 1px solid #333;
    padding-top: 20px;
    margin-top: 20px;
  }
  
  .footer-bottom a {
    color: #0F1035;
    text-decoration: none;
  }
  
  .footer-bottom a:hover {
    text-decoration: underline;
  }
	</style>
</head>
<body>
    <!-- navbar top -->
    <div class="container">
        <div class="navbar-top">
            <!--At the left side-->
            <div class="logo">
                
                <!-- <img src="img/logo.png" style="width:70px; height: 70px;">  --><h3 style="color: #0F1035;"><i class="fa-solid fa-user-group"></i>&nbsp;Auctionmate</h3>
              </div>

            <!--At the right side-->
            <div class="search"> 
              <form>
                  <input type="text" placeholder="Search..." class="searchInput">
                  <button type="button" class="btn" id="searchbut"><i class="fa-solid fa-magnifying-glass"></i></button>
              </form>
          </div>      
        </div>
    </div>
    <!-- navbar top -->

    <!-- navbar bottom -->
    <nav class="navbar navbar-expand-md" id="navbar-color">
           <div class="container">
            <!-- Toggler/collapsibe Button -->
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#collapsibleNavbar">
              <span><i class="fa-solid fa-bars"></i> <!---menu icon-->
            </button>
          
            <!-- Navbar links -->
            <div class="collapse navbar-collapse" id="collapsibleNavbar">
              <ul class="navbar-nav">
                <li class="nav-item">
                  <a class="nav-link" href="#">Home</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="#">Auctions</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="#">Categories</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link" href="#">How it works?</a>
                </li>
                <li class="nav-item">
                    <button class="nav-link login-btn"><a href="userLogin.html" style="text-decoration: none; color: black;"><i class="fa-regular fa-user"></i> &nbsp;Log In</a></button>
                </li>
              </ul>
            </div>
           </div> 
    </nav>
     <!-- navbar bottom -->

    <!-- home page content -->
    <div class="container home-content">
      <div class="row align-items-center">
          <!-- Left side content -->
          <div class="col-md-6">
            <h1 class="des">Your Gateway to Exceptional Auctions</h1>
            <p class="subDes">Unlock incredible deals and exclusive offers as a new member. Start your bidding journey today and discover a world of rare collectibles, antiques, and unique treasures waiting for your highest bid.</p>
              <div class="btn-group">
                  <a href="#" class="btn explore"><i class="fa-solid fa-globe"></i>&nbsp;Explore</a>
                  <!-- <a href="#" class="btn btn-outline-secondary">Create</a> -->
              </div>
              <div class="stats">
                  <span><i class="fa-solid fa-gavel"></i>&nbsp;50+ Auctions</span>
                  <span><i class="fa-solid fa-user"></i>&nbsp;100+ Sellers</span>
                  <span><i class="fa-solid fa-user"></i>&nbsp;200+ Bidders</span>
                  <!-- <span><box-icon name='user'></box-icon> Highest Bid $450000</span> -->
              </div>
          </div>
          <!-- Right side image -->
          <div class="col-md-6">
              <img src="img/homebg2.png" alt="auction" class="img-fluid">
          </div>
      </div>
  </div>
  <!-- home page content -->

  <!-- trending section -->
<div class="trending">
    <section class="trending-auctions">
      <div class="header">
          <h2 style="color: #0F1035;">Trending Auctions for You</h2>
          <a href="#" class="view-all" style="color: #0F1035;">View All Auctions <i class="fa-solid fa-arrow-right"></i></a>
      </div>
      <div class="cards">
          <div class="card">
              <div class="viewer-count">
                  <i class="fa fa-eye"></i> 146
              </div>
              <img src="img/arti1.jpeg" alt="Sakkyamuni Buddha" class="trendimg">
              <div class="info">
                  <h3>Hydria</h3>
                  <p class="end-label">Ends in:</p>
                  <p class="time">3h 25m</p>
                  <button class="bid-now btn-animated">Register </button>
              </div>
          </div>
          <div class="card">
              <div class="viewer-count">
                  <i class="fa fa-eye"></i> 102
              </div>
              <img src="img/arti2.jpg" alt="Victorian Elephant" class="trendimg">
              <div class="info">
                  <h3>Gold Hairnet</h3>
                  <p class="end-label">Ends in:</p>
                  <p class="time">5h 15m</p>
                  <button class="bid-now btn-animated">Register </button>
              </div>
          </div>
          <div class="card">
              <div class="viewer-count">
                  <i class="fa fa-eye"></i> 122
              </div>
              <img src="img/arti3.jpg" alt="Cultured Necklace" class="trendimg">
              <div class="info">
                  <h3> Golden Throne Chair</h3>
                  <p class="end-label">Ends in:</p>
                  <p class="time">2h 45m</p>
                  <button class="bid-now btn-animated">Register </button>
              </div>
          </div>
          <div class="card">
              <div class="viewer-count">
                  <i class="fa fa-eye"></i> 99
              </div>
              <img src="img/arti4.jpg" alt="Ancient Lock" class="trendimg">
              <div class="info">
                  <h3>Seated Cat</h3>
                  <p class="end-label">Ends in:</p>
                  <p class="time">1h 30m</p>
                  <button class="bid-now btn-animated">Register </button>
              </div>
          </div>
      </div>
    </section>
  </div>
<!-- trending section -->
        
<!-- Auction Item Categories Section -->
<div class="category">
  <div class="auction-categories">
    <div class="header-container">
      <h2 class="category-title">Explore Items</h2>
      <div class="nav-buttons">
        <button class="nav-button prev" onclick="prevCategory()"><i class="fa-solid fa-angle-left"></i></button>
        <button class="nav-button next" id="next" onclick="nextCategory()"><i class="fa-solid fa-angle-right"></i></button>
      </div>
    </div>
    <div class="button-container"></div>
    <div class="categories">
      <div class="category-card">
        <div class="category-images">
          <img src="img/antique1.png" alt="Antique 1">
          <img src="img/antique2.png" alt="Antique 2">
          <img src="img/antique3.png" alt="Antique 3">
          <img src="img/antique4.png" alt="Antique 4">
        </div>
        <h3>Antiques</h3>
        <p>45 Items</p>
        <button class="explore-button btn-animated">Explore</button>
      </div>
      <div class="category-card">
        <div class="category-images">
          <img src="img/jewelry1.png" alt="Jewelry 1">
          <img src="img/jewelry2.png" alt="Jewelry 2">
          <img src="img/jewelry3.png" alt="Jewelry 3">
          <img src="img/jewelry4.png" alt="Jewelry 4">
        </div>
        <h3>Jewelry</h3>
        <p>64 Items</p>
        <button class="explore-button btn-animated">Explore</button>
      </div>
      <div class="category-card">
        <div class="category-images">
          <img src="img/funiture1.jpeg" alt="Furniture 1">
          <img src="img/funiture2.jpg" alt="Furniture 2">
          <img src="img/funiture3.jpg" alt="Furniture 3">
          <img src="img/funiture4.jpg" alt="Furniture 4">
        </div>
        <h3>Furniture</h3>
        <p>27 Items</p>
        <button class="explore-button btn-animated">Explore</button>
      </div>
      <div class="category-card">
        <div class="category-images">
          <img src="img/artwork1.jpg" alt="Artwork 1">
          <img src="img/artwork2.jpg" alt="Artwork 2">
          <img src="img/artwork3.jpg" alt="Artwork 3">
          <img src="img/artwork4.jpg" alt="Artwork 4">
        </div>
        <h3>Artwork</h3>
        <p>33 Items</p>
        <button class="explore-button btn-animated">Explore</button>
      </div>
      
      <div class="category-card">
        <div class="category-images">
          <img src="img/other1.jpg" alt="Others 1">
          <img src="img/other2.jpg" alt="Others 2">
          <img src="img/other3.jpg" alt="Others 3">
          <img src="img/other4.jpg" alt="Others 4">
        </div>
        <h3>Others</h3>
        <p>50 Items</p>
        <button class="explore-button btn-animated">Explore</button>
      </div>
    </div>
  </div>
</div>
<!-- Auction Item Categories Section -->

<!--How it works Section------>
<section class="how-it-works">
  <h2 class="section-title">How It Works</h2>
  <div class="steps-container">
    <div class="step-card">
      <!-- <span class="step-number">Step 1</span> -->
      <img src="img/createAcc.png" alt="Step 1 Image" class="step-image">
      <h3 class="step-title">Create an Account</h3>
      <p class="step-description">Sign up to join our auction community and gain access to all the features of our platform.</p>
    </div>
    <div class="step-card">
      <!-- <span class="step-number">Step 2</span> -->
      <img src="img/request.jpg" alt="Step 2 Image" class="step-image">
      <h3 class="step-title">Request an Auction</h3>
      <p class="step-description">If you want to sell your items, fill out the auction request form to have your items listed in an upcoming auction.</p>
    </div>
    <div class="step-card">
      <!-- <span class="step-number">Step 3</span> -->
      <img src="img/placeBid.jpg" alt="Step 3 Image" class="step-image">
      <h3 class="step-title">Bid on Items</h3>
      <p class="step-description">If you are just a bidder, explore the various categories, browse the items, and place your bids to participate in the auctions.</p>
    </div>
  </div>
</section>
<!--How it works Section------>


<!-- Advertisement Section -->
<section class="advertisement">
  <div class="ad-container">
    <div class="ad-image">
      <img src="img/advertisement2 .png" alt="App Advertisement Image">
    </div>
    <div class="ad-text">
      <h1 class="ad-title">Bid From Anywhere</h1>
      <p>Access our auctions from anywhere and take part in bidding on your favorite items from the comfort of your home or on the go.</p>
    </div>
    </div>
  </div>
</section>
<!-- Advertisement Section -->


<!-- Footer Section -->
<footer class="footer">
  <div class="footer-container">
    <div class="footer-column">
      <h3 class="footer-title"><i class="fa-solid fa-user-group"></i>&nbsp;Auctionmate</h3>
      <p>Connect With Us</p>
      <div class="social-icons">
        <a href="#" class="social-icon"><i class="fa-brands fa-facebook" style="color: #0F1035 ;"></i></a>
        <a href="#" class="social-icon"><i class="fa-brands fa-twitter" style="color: #0F1035 ;"></i></a>
        <a href="#" class="social-icon"><i class="fa-brands fa-youtube" style="color: #0F1035 ;"></i></a>
        <a href="#" class="social-icon"><i class="fa-brands fa-instagram" style="color: #0F1035 ;"></i></a>
      </div>
    </div>
    <div class="footer-column">
      <h4 class="footer-title">Company</h4>
      <ul class="footer-links">
        <li><a href="#">Home</a></li>
        <li><a href="#">Auctions</a></li>
        <li><a href="#">Categories</a></li>
      </ul>
    </div>
    <div class="footer-column">
      <h4 class="footer-title">Support</h4>
      <ul class="footer-links">
        <li><a href="#">FAQs</a></li>
        <li><a href="#">Support Center</a></li>
        <li><a href="#">Contact Us</a></li>
      </ul>
    </div>
    <div class="footer-column">
      <h4 class="footer-title">Auctions</h4>
      <ul class="footer-links">
        <li><a href="#">Live Auctions</a></li>
        <li><a href="#">Become a Seller</a></li>
        <li><a href="#">How It Works</a></li>
      </ul>
    </div>
  </div>
  <div class="footer-bottom">
    <p>&copy; 2024 Auctionmate. All Rights Reserved.</p>
    <p><a href="#">Terms of Use</a> | <a href="#">Privacy Policy</a></p>
  </div>
</footer>
<!-- Footer Section -->
</body>
</html>