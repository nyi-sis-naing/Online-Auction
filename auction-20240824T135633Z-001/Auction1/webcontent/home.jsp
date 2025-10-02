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
    
    <!-- bootstrap link -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js" integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js" integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js" integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl" crossorigin="anonymous"></script>

    <!-- bootstrap link -->
    
    <!-- icons -->
    <script src="https://unpkg.com/boxicons@2.1.4/dist/boxicons.js"></script>
    <!-- icons -->

    <!---------font family--------->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700;1,900&display=swap" rel="stylesheet">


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