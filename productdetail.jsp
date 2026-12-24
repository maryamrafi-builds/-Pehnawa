
<%@ page import="java.sql.*" %>

<%
String id = request.getParameter("id");

String name = "";
String image = "";
String description = "";
String sizesText = "";

double price = 0;
boolean found = false;

if (id != null) {

    try {

        Class.forName("com.mysql.cj.jdbc.Driver");

        try (
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/pehnawa_signup",
                "root",
                ""
            );

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM products WHERE id = ?"
            )
        ) {

            ps.setInt(1, Integer.parseInt(id));

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    found = true;

                    name = rs.getString("product_name");
                    price = rs.getDouble("price");
                    image = rs.getString("image_url");
                    description = rs.getString("description");
                    sizesText = rs.getString("sizes");

                }
            }

        }

    } catch (Exception e) {

        application.log("Product detail error", e);

    }
}

String[] sizes = sizesText == null
        ? new String[0]
        : sizesText.split(",");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Product Details | PEHNAWA</title>

    <link rel="stylesheet" href="images/font/icon/css/all.min.css">

    <link rel="stylesheet" href="productdetail.css">

</head>

<body>

    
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


    <% if (found) { %>

    <!-- Product Detail Section -->

    <section class="product-container">

        <!-- LEFT SIDE IMAGE -->

        <div class="product-image">

            <img src="<%= image %>"
                 alt="<%= name %>">

        </div>


        <!-- RIGHT SIDE INFORMATION -->

        <div class="product-info">

            <p class="small-heading">
                PEHNAWA COLLECTION
            </p>

            <h1><%= name %></h1>

            <h2 class="price">
                Rs. <%= String.format("%,.0f", price) %>
            </h2>

            <div class="line"></div>

            <h3>Product Description</h3>

            <p class="description">

                <%= description == null
                    ? "Discover the elegance of PEHNAWA fashion."
                    : description %>

            </p>


            <!-- SIZE AND QUANTITY -->

            <form action="checkout.jsp" method="post">

                <input type="hidden"
       id="detail-product-name"
       value="<%= name %>">
                <input type="hidden"
                       name="productId"
                       value="<%= id %>">

                <div class="size-section">

                    <h3>Select Size</h3>

                    <div class="size-options">

                        <% for (String size : sizes) { %>

                            <label class="size-option">

                                <input type="radio"
                                       name="size"
                                       value="<%= size.trim() %>"
                                       required>

                                <span>
                                    <%= size.trim() %>
                                </span>

                            </label>

                        <% } %>

                    </div>

                </div>


                <div class="quantity-section">

                    <h3>Quantity</h3>

                    <input type="number"
                           name="quantity"
                           value="1"
                           min="1"
                           required>

                </div>


                <!-- BUTTONS -->

                <div class="buttons">

                   <!-- ADD TO CART BUTTON -->

    <button type="button"
        class="add-cart"
        onclick="addProductDetailToCart()">

    <i class="fa-solid fa-bag-shopping"></i>
    ADD TO CART

</button>


    <!-- BUY NOW BUTTON -->

    <button type="button"
            class="buy-now"
            onclick="buyNow()">

        BUY NOW

    </button>

                </div>

            </form>

            <div class="extra-info">

                <p>
                    <i class="fa-solid fa-truck"></i>
                    Fast & Reliable Delivery
                </p>

                <p>
                    <i class="fa-solid fa-shield-halved"></i>
                    Secure Shopping
                </p>

                <p>
                    <i class="fa-solid fa-heart"></i>
                    Made for Your Style
                </p>

            </div>

        </div>

    </section>

    <% } else { %>

        <div class="not-found">
            <h2>Product Not Found!</h2>
            <a href="homepage.jsp">Back to Home</a>
        </div>

    <% } %>


    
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
    <div class="footer-column">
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
            <script src="cursor.js"></script>
            <script src="wishlist.js"></script>
            
            
            <script>
          
function buyNow() {

    // First check login status
    fetch("user_status.jsp", { cache: "no-store" })

        .then(response => response.text())

        .then(data => {

            data = data.trim();

            // Check whether user is logged in
            if (!data.startsWith("IN|")) {

                showToast("Please login first to place your order!", "error");

               setTimeout(function() {
        window.location.href = "login.html";
    }, 1800);

                return;
            }

            // Get selected size
            let size = document.querySelector(
                'input[name="size"]:checked'
            );

            if (!size) {
                showToast("Please select your size first!,error");
                return;
            }

            // Get quantity
            const quantityInput = document.querySelector(
    'input[name="quantity"]'
);

const quantity = parseInt(quantityInput.value, 10);

if (!Number.isInteger(quantity) || quantity < 1 || quantity > 99) {
    showToast("Please enter a quantity between 1 and 99!", "error");
    return;
}

            if (quantity < 1 || !quantity) {
                showToast("Please enter a valid quantity!", "error");
                return;
            }

            // Get product ID
            let id = "<%= id %>";

            // Go to checkout
           const checkoutURL = new URL("checkout.jsp", window.location.href);

checkoutURL.searchParams.set("productId", id);
checkoutURL.searchParams.set("size", size.value);
checkoutURL.searchParams.set("quantity", quantity);

window.location.href = checkoutURL.toString();

        })

        .catch(error => {

            console.error("Login check error:", error);

           showToast("Unable to verify login. Please try again.", "error");

        });
}

            </script>

        
        <script>
function updateAccountStatus() {

    const accountLink = document.getElementById("account-link");
    const profileName = document.getElementById("profile-name");
    const profileEmail = document.getElementById("profile-email");
    const profileAvatar = document.getElementById("profile-avatar");
    const profileMenu = document.getElementById("profile-menu");

    if (!accountLink) return;

    fetch("user_status.jsp", { cache: "no-store" })

        .then(response => response.text())

        .then(data => {

            data = data.trim();

            if (data.startsWith("IN|")) {

                const parts = data.split("|");

                const userName = parts[1] || "";
                const userEmail = parts[2] || "";

                const initial = userName.trim()
                    ? userName.trim().charAt(0).toUpperCase()
                    : "U";

                accountLink.textContent = initial;

                accountLink.classList.add("profile-circle");
                accountLink.dataset.loggedIn = "true";

                accountLink.style.width = "30px";
                accountLink.style.height = "30px";
                accountLink.style.display = "inline-flex";
                accountLink.style.alignItems = "center";
                accountLink.style.justifyContent = "center";
                accountLink.style.backgroundColor = "#245C56";
                accountLink.style.color = "#ffffff";
                accountLink.style.borderRadius = "50%";
                accountLink.style.padding = "0";
                accountLink.style.fontSize = "14px";
                accountLink.style.fontWeight = "bold";

                accountLink.href = "login.html";
                accountLink.title = "My Profile";

                profileName.textContent = userName;
                profileEmail.textContent = userEmail;
                profileAvatar.textContent = initial;

            } else {

                accountLink.innerHTML =
                    '<i class="fa-regular fa-user"></i>';

                accountLink.classList.remove("profile-circle");
                accountLink.dataset.loggedIn = "false";
                accountLink.removeAttribute("style");

                accountLink.href = "login.html";
                accountLink.title = "Login";

                profileMenu.classList.remove("show");
            }

        })

        .catch(error => {
            console.error("Account status error:", error);
        });
}


// PROFILE DROPDOWN CLICK

document.addEventListener("DOMContentLoaded", function() {

    updateAccountStatus();

    const accountLink = document.getElementById("account-link");
    const profileMenu = document.getElementById("profile-menu");

    if (!accountLink || !profileMenu) return;

    accountLink.addEventListener("click", function(event) {

        if (accountLink.dataset.loggedIn === "true") {

            event.preventDefault();
            event.stopPropagation();

            profileMenu.classList.toggle("show");
        }

    });

    document.addEventListener("click", function(event) {

        if (
            !profileMenu.contains(event.target) &&
            !accountLink.contains(event.target)
        ) {
            profileMenu.classList.remove("show");
        }

    });

});

    <%-- product zoom animation --%>
    
document.addEventListener("DOMContentLoaded", function () {

    const imageContainer = document.querySelector(".product-image");
    const productImage = imageContainer?.querySelector("img");

    if (!imageContainer || !productImage) {
        console.log("Product image not found!");
        return;
    }

    imageContainer.addEventListener("mouseenter", function () {
        imageContainer.classList.add("zoom-active");
    });

    imageContainer.addEventListener("mousemove", function (event) {

        const rect = imageContainer.getBoundingClientRect();

        const x = ((event.clientX - rect.left) / rect.width) * 100;
        const y = ((event.clientY - rect.top) / rect.height) * 100;

        productImage.style.transformOrigin = x + "% " + y + "%";

    });

    imageContainer.addEventListener("mouseleave", function () {

        imageContainer.classList.remove("zoom-active");
        productImage.style.transformOrigin = "center center";

    });

});

    <%-- add to cart count --%>

function addProductDetailToCart() {

    // Get selected size
    const selectedSize = document.querySelector(
        'input[name="size"]:checked'
    );

    if (!selectedSize) {
        showToast("Please select your size first!", "error");
        return;
    }

    // Get quantity
    const quantityInput = document.querySelector(
        'input[name="quantity"]'
    );

    const quantity = Number(quantityInput.value);

    if (!Number.isInteger(quantity) || quantity < 1) {
        showToast("Please enter a valid quantity!", "error");
        return;
    }

    // Get product name
    const productName = document.getElementById(
        "detail-product-name"
    ).value;

    // Prepare request
    const formData = new URLSearchParams();

    formData.append("product", productName);
    formData.append("bulk", "1");

    // Send product to server
    fetch("add_to_cart.jsp", {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },
        body: formData,
        credentials: "same-origin"
    })

    .then(response => {

       if (response.status === 401) {

    showToast("Please login first to add products to your bag!", "error");

    setTimeout(function() {
        window.location.href = "login.html";
    }, 1800);

    return null;
}

        if (!response.ok) {
            throw new Error("Unable to add product");
        }

        return response.text();

    })

    .then(result => {

        if (result === null) return;

        if (result.trim() === "success") {

            showToast(productName + " added to your bag!");

            updateCartCount();

        } else {

            showToast("Something went wrong!", "error");

        }

    })

    .catch(error => {

        console.error("Product detail cart error:", error);

        showToast("Unable to add product. Please try again!", "error");

    });

}


</script>

    <!-- PEHNAWA TOAST NOTIFICATION -->

<div id="pehnawa-toast" class="pehnawa-toast">

    <i id="toast-icon" class="fa-solid fa-circle-check"></i>

    <span id="toast-message">
        Product added successfully!
    </span>

</div>
</body>
</html>