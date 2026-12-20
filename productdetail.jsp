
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

    <!-- Navigation -->

    <header class="header">

        <a href="homepage.jsp" class="logo">
            <img src="logo2.png" alt="PEHNAWA">
        </a>

        <nav>
            <a href="homepage.jsp">Home</a>
            <a href="eastern.jsp">Eastern Wear</a>
            <a href="western.jsp">Western Wear</a>
        </nav>

        <a href="cart.jsp" class="cart-icon">
            <i class="fa-solid fa-bag-shopping"></i>
            Cart
        </a>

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

            <form action="addToCart.jsp" method="post">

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

                    <button type="submit"
                            class="add-cart">

                        <i class="fa-solid fa-bag-shopping"></i>

                        ADD TO CART

                    </button>

                    <button type="submit"
                            class="buy-now"
                            formaction="checkout.jsp">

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


    <footer>
        <p>© 2026 PEHNAWA | Wear Your Story</p>
    </footer>

</body>
</html>
