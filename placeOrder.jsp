
<%@ page import="java.sql.*" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="com.pehnawa.mail.EmailSender" %>

<%
request.setCharacterEncoding("UTF-8");

// Get customer details
String id = request.getParameter("id");
String size = request.getParameter("size");
String customerName = request.getParameter("customer_name");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String address = request.getParameter("address");
String city = request.getParameter("city");
String postalCode = request.getParameter("postal_code");

int quantity = 0;
int productId = 0;

// Validate required information
if (id == null || size == null || size.trim().isEmpty()
        || customerName == null || customerName.trim().isEmpty()
        || email == null || email.trim().isEmpty()
        || phone == null || phone.trim().isEmpty()
        || address == null || address.trim().isEmpty()
        || city == null || city.trim().isEmpty()
        || postalCode == null || postalCode.trim().isEmpty()) {

    response.sendError(400, "Please complete all delivery details.");
    return;
}

try {
    productId = Integer.parseInt(id);
    quantity = Integer.parseInt(request.getParameter("quantity"));

    if (productId < 1 || quantity < 1 || quantity > 99) {
        throw new Exception("Invalid product or quantity.");
    }

} catch (Exception e) {
    response.sendError(400, "Invalid product ID or quantity.");
    return;
}

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    try (
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/pehnawa_signup",
            "root",
            ""
        )
    ) {

        // Get the latest product information from database
        String productSQL =
            "SELECT product_name, price FROM products WHERE id = ?";

        String productName = "";
        double price = 0;

        try (PreparedStatement productPS =
                 con.prepareStatement(productSQL)) {

            productPS.setInt(1, productId);

            try (ResultSet rs = productPS.executeQuery()) {

                if (!rs.next()) {
                    response.sendError(404, "Product not found.");
                    return;
                }

                productName = rs.getString("product_name");
                price = rs.getDouble("price");
            }
        }

        // Calculate total on the server
        double total = price * quantity;

        // Save order in database
        String insertSQL =
            "INSERT INTO customer_orders " +
            "(product_id, product_name, customer_name, email, phone, " +
            "address, city, postal_code, selected_size, quantity, price, total) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = con.prepareStatement(insertSQL)) {

            ps.setInt(1, productId);
            ps.setString(2, productName);
            ps.setString(3, customerName.trim());
            ps.setString(4, email.trim());
            ps.setString(5, phone.trim());
            ps.setString(6, address.trim());
            ps.setString(7, city.trim());
            ps.setString(8, postalCode.trim());
            ps.setString(9, size.trim());
            ps.setInt(10, quantity);
            ps.setDouble(11, price);
            ps.setDouble(12, total);

            
int result = ps.executeUpdate();

if (result > 0) {

    // Send order confirmation email
    // Email failure will NOT cancel the saved order
    try {

        EmailSender.sendOrderConfirmation(
            email.trim(),
            customerName.trim(),
            productName,
            size.trim(),
            quantity,
            price,
            total
        );

        application.log("Order confirmation email sent to: " + email.trim());

    } catch (Exception mailEx) {

        application.log(
            "Order saved successfully, but confirmation email failed.",
            mailEx
        );

    }

    // Return to checkout and show success popup
    String encodedSize = URLEncoder.encode(size, "UTF-8");

    response.sendRedirect(
        "checkout.jsp?productId=" + productId
        + "&size=" + encodedSize
        + "&quantity=" + quantity
        + "&ordered=1"
    );

    return;
}

        }
    }

} catch (Exception e) {

    application.log("Place order error", e);
    response.sendError(500, "Unable to save your order. Please try again.");
}
%>
