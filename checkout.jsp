
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>

<%
String id = request.getParameter("productId");
String selectedSize = request.getParameter("size");
String quantityText = request.getParameter("quantity");

String name = "";
String image = "";
double price = 0;
boolean found = false;

int quantity = 1;

// Cart checkout mode when no productId is provided
boolean cartMode = (id == null || id.trim().isEmpty());

// Store cart products
List<Map<String, Object>> cartProducts =
    new ArrayList<Map<String, Object>>();

// Validate quantity for Buy Now
try {
    if (quantityText != null && !quantityText.trim().isEmpty()) {
        quantity = Integer.parseInt(quantityText);
    }

    if (quantity < 1 || quantity > 99) {
        quantity = 1;
    }

} catch (Exception e) {
    quantity = 1;
}

// BUY NOW: Get one product
if (!cartMode) {

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        try (
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/pehnawa_signup",
                "root",
                ""
            );

            PreparedStatement ps = con.prepareStatement(
                "SELECT id, product_name, price, image_url FROM products WHERE id = ?"
            )
        ) {

            ps.setInt(1, Integer.parseInt(id));

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    found = true;
                    name = rs.getString("product_name");
                    image = rs.getString("image_url");
                    price = rs.getDouble("price");
                }
            }
        }

    } catch (Exception e) {
        application.log("Checkout product error", e);
    }
}

// CART CHECKOUT: Get all products from session
else {

    List<String> cart =
        (List<String>) session.getAttribute("cart");

    if (cart != null && !cart.isEmpty()) {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (
                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/pehnawa_signup",
                    "root",
                    ""
                );

                PreparedStatement ps = con.prepareStatement(
                    "SELECT id, product_name, price, image_url FROM products WHERE product_name = ?"
                )
            ) {

                for (String product : cart) {

                    ps.setString(1, product);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {

                            Map<String, Object> item =
                                new HashMap<String, Object>();

                            item.put("id", rs.getInt("id"));
                            item.put("name", rs.getString("product_name"));
                            item.put("price", rs.getDouble("price"));
                            item.put("image", rs.getString("image_url"));

                            cartProducts.add(item);
                        }
                    }
                }
            }

        } catch (Exception e) {
            application.log("Cart checkout error", e);
        }
    }

    found = !cartProducts.isEmpty();
}

double total = price * quantity;
%>


<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Checkout | PEHNAWA</title>

    <link rel="stylesheet"
          href="images/font/icon/css/all.min.css">

    <link rel="stylesheet"
          href="checkout.css">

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

<div class="checkout-container">

    <h1>Complete Your Order</h1>

    <p class="subtitle">
        Thank you for choosing PEHNAWA!
    </p>


    <!-- PRODUCT DETAILS -->

    <div class="product-box">

        <div class="product-image">

            <img src="<%= image %>"
                 alt="<%= name %>">

        </div>

        <div class="product-details">

            <p class="collection">PEHNAWA COLLECTION</p>

            <h2><%= name %></h2>

            <p>
                Price:
                Rs. <%= String.format("%,.0f", price) %>
            </p>

            <p>
                Selected Size:
                <%= selectedSize == null ? "Not selected" : selectedSize %>
            </p>

            <p>
                Quantity: <%= quantity %>
            </p>

            <h3>
                Total:
                Rs. <%= String.format("%,.0f", total) %>
            </h3>

        </div>

    </div>


    <!-- CUSTOMER INFORMATION -->

    <div class="delivery-section">

        <h2>Delivery Information</h2>

        <p>
            Please enter your details to complete your order.
        </p>

        <form action="placeOrder.jsp" method="post">

            <input type="hidden"
       name="id"
       value="<%= id %>">

            <input type="hidden"
                   name="size"
                   value="<%= selectedSize == null ? "" : selectedSize %>">

            <input type="hidden"
                   name="quantity"
                   value="<%= quantity %>">

            <input type="hidden"
                   name="total"
                   value="<%= total %>">


            <label>Full Name</label>

            <input type="text"
                   name="customer_name"
                   placeholder="Enter your full name"
                   required>


            <label>Email Address</label>

            <input type="email"
                   name="email"
                   placeholder="Enter your email address"
                   required>


            <label>Phone Number</label>

            <input type="tel"
                   name="phone"
                   placeholder="03XX-XXXXXXX"
                   pattern="[0-9]{11}"
                   title="Enter an 11-digit phone number"
                   required>


            <label>Complete Delivery Address</label>

            <textarea name="address"
                      placeholder="House number, street, area..."
                      rows="4"
                      required></textarea>


            <label>City</label>

            <input type="text"
                   name="city"
                   placeholder="Enter your city"
                   required>


            <label>Postal Code</label>

            <input type="text"
                   name="postal_code"
                   placeholder="Enter postal code"
                   required>


            <div class="final-total">

                <span>Total Amount</span>

                <strong>
                    Rs. <%= String.format("%,.0f", total) %>
                </strong>

            </div>


            <button type="submit" class="place-order">

                PLACE ORDER

                <i class="fa-solid fa-arrow-right"></i>

            </button>

        </form>

    </div>

</div>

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

    <!-- ORDER SUCCESS POPUP -->

<div class="success-overlay" id="successPopup">

    <div class="success-box">

        <div class="success-icon">
            <i class="fa-solid fa-check"></i>
        </div>

        <h2>Order Placed!</h2>

        <p>Thank you for shopping with Pehnawa.</p>

        <div class="success-message">
            Your order has been received successfully.
        </div>

        <button onclick="continueShopping()">
            CONTINUE SHOPPING
        </button>

    </div>

</div>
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
            showToast("Please login first!", "error");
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
    <%-- ORDER SUCCESS POPUP --%>
    function showOrderSuccess() {
    document.getElementById("successPopup").classList.add("show");
}

function continueShopping() {
    window.location.href = "homepage.jsp";
}
    // Show popup after successful order placement
const urlParams = new URLSearchParams(window.location.search);

if (urlParams.get("ordered") === "1") {
    showOrderSuccess();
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
