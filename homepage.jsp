<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="images/font/icon/css/all.min.css">

        <link rel="stylesheet" href="homepage.css"> 

    <script src="homepage.js" defer></script>
    <title>Home page</title>
</head>
<body>
 <!-- Navigation Bar -->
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
        
        <a href="#site-footer">Blog</a>
<a href="#footer-contact">Contact</a>
    
    </nav>

    <div  class="header-icons">
        <a href="#" class="cart"
   title="Wishlist"
   onclick="openWishlist(event)">

    <i class="fa-solid fa-heart"></i>
    <span id="wish_count">0</span>

</a>
    <a href="#" class="cart"
   title="Shopping Cart"
   onclick="openCart(event)">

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

            <a href="#" class="profile-item"
   onclick="event.preventDefault(); 
            document.getElementById('profile-menu').classList.remove('show');
            openWishlist(event);">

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
        <!-- WISHLIST OVERLAY -->
<div class="wishlist-overlay"
     id="wishlist-overlay"
     onclick="closeWishlist()">
</div>

<!-- WISHLIST DRAWER -->
<aside class="wishlist-drawer" id="wishlist-drawer">

    <div class="wishlist-header">
        <h2><i class="fa-solid fa-heart"></i> My Wishlist</h2>

        <button type="button"
                class="wishlist-close"
                onclick="closeWishlist()">
            <i class="fa-solid fa-xmark"></i>
        </button>
    </div>

    <div class="wishlist-items" id="wishlist-items">
        <p class="wishlist-loading">Loading wishlist...</p>
    </div>

    <div class="wishlist-footer">

    <div class="wishlist-total">
        <span>Total Amount</span>
        <strong id="wishlist-total">Rs. 0</strong>
    </div>

    <button type="button"
            class="wishlist-add-all"
            id="wishlist-add-all"
            onclick="addAllToBag()">

        <i class="fa-solid fa-bag-shopping"></i>
        Add All to Bag

    </button>

</div>
</aside>
<!-- CART OVERLAY -->
<div class="cart-overlay"
     id="cart-overlay"
     onclick="closeCart()">
</div>


<!-- CART DRAWER -->
<aside class="cart-drawer" id="cart-drawer">

    <!-- CART HEADER -->
    <div class="cart-header">

        <h2>
            <i class="fa-solid fa-bag-shopping"></i>
            My Shopping Bag
        </h2>

        <button type="button"
                class="cart-close"
                onclick="closeCart()">

            <i class="fa-solid fa-xmark"></i>

        </button>

    </div>


    <!-- CART ITEMS -->
    <div class="cart-items" id="cart-items">

        <div class="cart-empty">

            <i class="fa-solid fa-bag-shopping"></i>

            <h3>Your Bag is Empty</h3>

            <p>Discover your favourite styles at Pehnawa!</p>

            <button onclick="closeCart()">
                CONTINUE SHOPPING
            </button>

        </div>

    </div>


    <!-- CART FOOTER -->
    <div class="cart-footer">

        <div class="cart-total">

            <span>Subtotal</span>

            <strong id="cart-total">
                Rs. 0
            </strong>

        </div>

        <p class="cart-note">
            Shipping charges calculated at checkout.
        </p>

        <button type="button"
                class="cart-checkout"
                onclick="window.location.href='checkout.jsp'">

            PROCEED TO CHECKOUT

            <i class="fa-solid fa-arrow-right"></i>

        </button>

        <button type="button"
                class="cart-continue"
                onclick="closeCart()">

            CONTINUE SHOPPING

        </button>

    </div>

</aside>
</header>

    <!-- Hero Section -->
    <section class="hero" id="home">
        <div class="hero-content">
            <p class="small-title">DISCOVER YOUR STYLE</p>

            <h1>More Than<br>Just Style.</h1>

            <p class="description">
                At Pehnawa, we believe clothing is more
                than what you wear - it's how you
                express your story.
            </p>

            <a href="#shop" class="main-button">SHOP NOW <i class="fa-solid fa-arrow-right-long"></i></a>
        </div>
    </section>

    <!-- Collections -->
    <section class="section " id="collections">
        <p class="small-title">SHOP BY COLLECTION</p>
        <h2>Find Your Perfect Fit</h2>

        <div class="collections reveal">

            <div class="collection-card eastern" id="eastern">
                <div>
                    <h3>Eastern<br>Wear</h3>
                    <p>Grace in every detail.</p>
                    <a href="eastern.jsp" class="small-button">SHOP NOW <i class="fa-solid fa-arrow-right-long"></i></a>

                </div>
            </div>

            <div class="collection-card western" id="western">
                <div>
                    <h3>Western<br>Wear</h3>
                    <p>Effortless. Everyday. You.</p>
                     <a href="western.jsp" class="small-button">SHOP NOW <i class="fa-solid fa-arrow-right-long"></i></a>

                </div>
            </div>

        </div>
    </section>

    <!-- shop section -->

     <div class="shop-section" id="shop">
         <div class="shop-heading reveal">
            <p>BESTSELLERS</p>
            <h1>Our Most Loved Pieces</h1>
       </div>

       
<%
String url = "jdbc:mysql://localhost:3306/pehnawa_signup";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    try (
        Connection con = DriverManager.getConnection(url, "root", "");
        PreparedStatement ps = con.prepareStatement(
           "SELECT id, product_name, price, image_url FROM products WHERE featured = TRUE"
        );
        ResultSet rs = ps.executeQuery()
    ) {

        while (rs.next()) {
            int id = rs.getInt("id");
            String name = rs.getString("product_name");
            double price = rs.getDouble("price");
            String image = rs.getString("image_url");
%>
        
    
<div class="box reveal product-card">
    <div class="box-content">

         <div class="box-img"
             style="background-image: url('<%= image %>'); cursor: pointer;"
             onclick="window.location.href='productdetail.jsp?id=<%= id %>'">

            <button class="wishlist"
                    onclick="toggleWishlist(this, this.dataset.productId)"
                    data-product-id="<%= id %>">

                <i class="fa-regular fa-heart"></i>

            </button>

        </div>

        <div class="pic-info">
            <p>
                <%= name %> <br>
                <span>Rs. <%= String.format("%,.0f", price) %></span>
            </p>
        </div>

        <button class="add-to-cart"
                onclick="addToCart(this.dataset.name)"
                data-name="<%= name %>">

            <i class="fa-solid fa-bag-shopping"></i>
            Add to Bag

        </button>

    </div>
</div>


<%
        }
    }

} catch (Exception e) {
    application.log("Homepage product error", e);
    out.println("Unable to load products.");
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
         <footer class="site-footer" id="site-footer">
        <div class="footer-container">

    <!-- Brand -->
    <div class="footer-brand">
      <a href="#home" class="footer-logo">
        <img src="logo2.png" alt="Pehnawa Logo">
      </a>

      <p class="brand-description">
        Pehnawa blends timeless Eastern elegance with
        modern Western style, helping you express your
        unique story through fashion.
      </p>

      <div class="social-links">
        <a href="#" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
        <a href="#" aria-label="TikTok"><i class="fa-brands fa-tiktok"></i></a>
        <a href="#" aria-label="Snapchat"><i class="fa-brands fa-snapchat"></i></a>
        <a href="#" aria-label="YouTube"><i class="fa-brands fa-youtube"></i></a>
      </div>
    </div>

    <!-- Quick Links -->
    <div class="footer-column" >
      <h3>Quick Links</h3>
      <a href="homepage.jsp">Home</a>
      
      <a href="#collections">Collections</a>
      <a href="eastern.jsp">Eastern Wear</a>
      <a href="western.jsp">Western Wear</a>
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
    <div class="footer-column footer-contact" id="footer-contact">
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
    <p><i class="fa-regular fa-copyright"></i> 2026 Pehnawa. All rights reserved.</p>
    <p>Designed with care · Wear Your Story.</p>
  </div>
</footer>
            <div class="cursor-dot"></div>
            <div class="cursor-outline"></div>
                <script src="cart.js"></script>
            <script src="wishlist.js"></script>
            <!-- PEHNAWA TOAST NOTIFICATION -->
<div id="pehnawa-toast" class="pehnawa-toast">
    <i id="toast-icon" class="fa-solid fa-circle-check"></i>
    <span id="toast-message">Product added successfully!</span>
</div>
</body>
</html>




