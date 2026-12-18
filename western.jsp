<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>PEHNAWA | Western Wear</title>

    <link rel="stylesheet" href="western.css">

    <link rel="stylesheet" href="images/font/icon/css/all.min.css">
    <link rel="stylesheet" href="images/font/icon/css/fontawesome.min.css">
</head>

<body>

    <!-- HEADER -->
    <header class="header">
    <div class="logo"> 
    <img src="logo2.png" alt="PEHNAWA">
    </div>
    <nav>
        <a href="homepage.jsp">Home</a>
        <div class="dropdown">
        <a href="#collections" class="dropdown-link">
            Collections <span class="arrow"><i class="fa-solid fa-sort-down"></i></span>
        </a>

        <div class="dropdown-menu">
            <a href="eastern.jsp" class="dropdown-item">
                <span>Eastern Wear</span>
                <span class="right-arrow"><i class="fa-solid fa-arrow-right-long"></i></span>
            </a>

            <a href="western.jsp" class="dropdown-item">
                <span>Western Wear</span>
                <span class="right-arrow"><i class="fa-solid fa-arrow-right-long"></i></span>
            </a>
        </div>
    </div>
        <a href="#shop">Shop</a>
        <a href="#about">Blog</a>
        <a href="#contact">Contact</a>
    
    </nav>

    <div  class="header-icons">
        <a href="#" class="cart" title="Wishlist">
         <i class="fa-solid fa-heart"></i>
        <span id="wish_count">0</span> 
            </a>
    <a href="#" class="cart" title="shopping Cart">
    <i class="fa-solid fa-bag-shopping"></i>
    <span id="cart_count">0</span>
</a>

<div class="profile-dropdown">

    <a href="login.html" class="account" id="account-link" title="Login">
        <i class="fa-regular fa-user"></i>
    </a>

    <div class="profile-menu" id="profile-menu">

        <div class="profile-header">
            <div class="profile-avatar" id="profile-avatar">U</div>

            <div class="profile-info">
                <h3 id="profile-name">Username</h3>
                <p id="profile-email">user@email.com</p>
            </div>
        </div>

        <hr>

            <a href=# class="profile-item">
            <i class="fa-solid fa-bag-shopping"></i>
            <span>My Orders</span>
            <i class="fa-solid fa-angle-right"></i>
        </a>

            <a href=# class="profile-item">
            <i class="fa-regular fa-heart"></i>
            <span>My Wishlist</span>
            <i class="fa-solid fa-angle-right"></i>

        </a>
            <hr>
            <a href="logout.jsp" class="profile-item logout-item">
            <i class="fa-solid fa-right-from-bracket"></i>
            <span>Logout</span>
        </a>

    </div>
</div>
        </div>
</header>


    <!-- HERO SECTION -->
    <section class="western-hero">

        <div class="hero-content">
            <p class="eyebrow">THE WESTERN EDIT</p>

            <h1>Modern Looks.<br>Timeless Confidence.</h1>

            <p>
                Discover everyday essentials, elegant dresses
                and contemporary styles made for your story.
            </p>

            <a href="#collection" class="shop-btn">
                EXPLORE COLLECTION <i class="fa-solid fa-arrow-right-long"></i>
            </a>
        </div>

    </section>


    <!-- INTRODUCTION -->
    <section class="intro">
        <p class="eyebrow">YOUR STYLE, YOUR STORY</p>

        <h2>Western Wear Collection</h2>

        <p>
            From effortless everyday outfits to statement looks,
            explore styles that bring comfort and elegance together.
        </p>
    </section>


    <!-- CATEGORY FILTERS -->
<section class="categories">

    <button class="category-btn active"
            onclick="filterProducts('all', this)">
        All
    </button>

    <button class="category-btn"
            onclick="filterProducts('dress', this)">
        dress
    </button>

    <button class="category-btn"
            onclick="filterProducts('tops', this)">
        Tops
    </button>

    <button class="category-btn"
            onclick="filterProducts('bottom', this)">
        skirt and trousers
    </button>

</section>
    <!-- PRODUCTS -->
    <section class="collection" id="collection">

        <div class="section-heading" id="shop">
            <div>
                <p class="eyebrow">MADE FOR EVERY MOMENT</p>
                <h2>Explore Our Styles</h2>
            </div>

            <span id="product-count">16 Products</span>
        </div>
<div class="product-grid">

<%
String url = "jdbc:mysql://localhost:3306/pehnawa_signup";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    try (
        Connection con = DriverManager.getConnection(url, "root", "");
        PreparedStatement ps = con.prepareStatement(
            "SELECT product_name, price, image_url, category " +
            "FROM products WHERE collection = ?"
        )
    ) {

        ps.setString(1, "western");

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                String name = rs.getString("product_name");
                double price = rs.getDouble("price");
                String image = rs.getString("image_url");
                String category = rs.getString("category");
%>

                <div class="product-card title-card"
                     data-category="<%= category %>">

                    <div class="product-image">
                        <img src="<%= image %>" alt="<%= name %>">
                    </div>

                    <div class="product-info">

                        <h3><%= name %></h3>

                        <span class="price">
                            Rs. <%= String.format("%,.0f", price) %>
                        </span>

                        <button class="bag-btn"
                                onclick="addToBag(this.dataset.name)"
                                data-name="<%= name %>">

                            <i class="fa-solid fa-bag-shopping"></i>
                            Add to Bag
                        </button>

                        <button class="wishlist-btn"
                                onclick="toggleWishlist(this, this.dataset.name)"
                                data-name="<%= name %>">

                            <i class="fa-regular fa-heart"></i>
                        </button>

                    </div>
                </div>

<%
            }
        }
    }

} catch (Exception e) {
    application.log("Western products error", e);
    out.println("<p>Unable to load Western products.</p>");
}
%>

</div>

    </section>
   <!-- FOOTER -->
      
        <section class="benifits ">
           <div class="benifit reveal">
             <i class="fa-solid fa-truck"></i>
            <h4>Fast & Reliable Delivery </h4>
            <p>Your order, on time.</p>
           </div>


           <div class="benifit reveal">
            <i class="fa-regular fa-circle-check"></i>
            <h4>Secure Payments </h4>
            <p>Shop with confidence.</p>
           </div>

     
           <div class="benifit reveal">
        <i class="fa-regular fa-heart"></i>           
        <h4>Easy Returns </h4>
            <p>Hassie-free experience.</p>
           </div>

       
           <div class="benifit reveal">
            <i class="fa-brands fa-pagelines"></i>            
            <h4>Sustainable Choices </h4>
            <p>A kinder tomorrow.</p>
           </div>

        </section>

        <!-- main footer         -->
         <footer class="site-footer">
        <div class="footer-container">

    <!-- Brand -->
    <div class="footer-brand">
      <a href="#home" class="footer-logo">
        <img src="logo2.png" alt="Pehnawa Logo">
      </a>

      <p class="brand-description">
        Pehnawa blends timeless Eastern elegance with
        modern Western style, helping you express your
        unique story through fashion.</p>

      <div class="social-links">
        <a href="#" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
        <a href="#" aria-label="TikTok"><i class="fa-brands fa-tiktok"></i></a>
        <a href="#" aria-label="Snapchat"><i class="fa-brands fa-snapchat"></i></a>
        <a href="#" aria-label="YouTube"><i class="fa-brands fa-youtube"></i></a>
      </div>
    </div>

    <!-- Quick Links -->
    <div class="footer-column">
      <h3>Quick Links</h3>
      <a href="#home">Home</a>
      <a href="#shop">Shop</a>
      <a href="#collections">Collections</a>
      <a href="#eastern">Eastern Wear</a>
      <a href="#western">Western Wear</a>
      <a href="#about">About Us</a>
      
    </div>

    <!-- Customer Service -->
    <div class="footer-column">
      <h3>Customer Service</h3>
      <a href="#shipping">Shipping & Returns</a>
      <a href="#size-guide">Size Guide</a>
      <a href="#payment">Payment Methods</a>
      <a href="#faq">FAQs</a>
      <a href="#privacy">Privacy Policy</a>
      <a href="#terms">Terms & Conditions</a>
    </div>

    <!-- Newsletter and Contact -->
    <div class="footer-column footer-contact">
      <h3>Stay Connected</h3>
      <p>Subscribe to our newsletter for the latest
        collections, updates and special offers.</p>

      <form class="newsletter-form"
            onsubmit="event.preventDefault(); alert('Thank you for subscribing!');">
        <input type="email"
               placeholder="Enter your email address"
               aria-label="Email address"
               required>
        <button type="submit" aria-label="Subscribe">
          <i class="fa-solid fa-arrow-right"></i>
        </button>
      </form>

      
    </div>

  </div>

  <!-- Bottom Bar -->
  <div class="footer-bottom">
    <p>© 2026 Pehnawa. All rights reserved.</p>
    <p>Designed with care · Wear Your Story.</p>
  </div>
</footer>
    <script src="western.js"></script>
    <script src="cursor.js"></script>
             <div class="cursor-dot"></div>
            <div class="cursor-outline"></div>

</body>
</html>
