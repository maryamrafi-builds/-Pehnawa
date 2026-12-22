
<%@ page import="java.util.*, java.sql.*" %>
<%@ page contentType="application/json; charset=UTF-8" %>

<%!
    public String escapeJSON(String value) {
        if (value == null) return "";
        return value.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r");
    }
%>

<%
response.setContentType("application/json");
response.setCharacterEncoding("UTF-8");
String removeProduct = request.getParameter("remove");

if (removeProduct != null && !removeProduct.trim().isEmpty()) {

    List<String> cart =
        (List<String>) session.getAttribute("cart");

    if (cart != null) {
        cart.remove(removeProduct);
        session.setAttribute("cart", cart);
    }

    out.print("{\"success\":true}");
    return;
}

List<String> cart = (List<String>) session.getAttribute("cart");

StringBuilder json = new StringBuilder("[");
boolean first = true;

if (cart != null && !cart.isEmpty()) {

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        String url = "jdbc:mysql://localhost:3306/pehnawa_signup";

        try (Connection con = DriverManager.getConnection(url, "root", "");
             PreparedStatement ps = con.prepareStatement(
                 "SELECT id, product_name, price, image_url FROM products WHERE product_name = ?"
             )) {

            for (String product : cart) {

                ps.setString(1, product);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        if (!first) {
                            json.append(",");
                        }

                        json.append("{")
                            .append("\"id\":").append(rs.getInt("id")).append(",")
                            .append("\"name\":\"").append(escapeJSON(rs.getString("product_name"))).append("\",")
                            .append("\"price\":").append(rs.getDouble("price")).append(",")
                            .append("\"image\":\"").append(escapeJSON(rs.getString("image_url"))).append("\"")
                            .append("}");

                        first = false;
                    }
                }
            }
        }

    } catch (Exception e) {
        response.setStatus(500);
        application.log("Cart products error", e);
    }
}

json.append("]");
out.print(json.toString());
%>
