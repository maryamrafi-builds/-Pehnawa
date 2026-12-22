
<%@ page import="java.util.*" %>
<%@ page contentType="text/plain; charset=UTF-8" %>

<%
boolean bulk = "1".equals(request.getParameter("bulk"));

String[] products = request.getParameterValues("product");

// Check login
if (session.getAttribute("userId") == null) {

    if (bulk) {
        response.setStatus(401);
        out.print("Please login first.");
    } else {
        String product = request.getParameter("product");

        if (product != null && !product.trim().isEmpty()) {
            session.setAttribute("pendingProduct", product);
        }

        response.sendRedirect("login.html");
    }

    return;
}

// Get existing cart
List<String> cart =
    (List<String>) session.getAttribute("cart");

if (cart == null) {
    cart = new ArrayList<String>();
}

// Add selected products
if (products != null) {

    for (String product : products) {

        if (product != null && !product.trim().isEmpty()) {

            product = product.trim();

            // Avoid adding the same product twice
            if (!cart.contains(product)) {
                cart.add(product);
            }
        }
    }
}

session.setAttribute("cart", cart);

// AJAX request from Add All button
if (bulk) {
    out.print("success");
} else {
    response.sendRedirect("homepage.jsp?cart=added");
}
%>
