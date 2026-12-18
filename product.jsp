
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Pehnawa Products</title>
</head>
<body>

<h1>Our Products</h1>

<%
String url = "jdbc:mysql://localhost:3306/pehnawa_signup";

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    try (
        Connection con = DriverManager.getConnection(url, "root", "");
        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM products"
        );
        ResultSet rs = ps.executeQuery()
    ) {

        while (rs.next()) {
            String name = rs.getString("product_name");
            double price = rs.getDouble("price");
            String image = rs.getString("image_url");
%>

    <div style="margin:20px;">

        <img src="<%= image %>"
             alt="<%= name %>"
             width="200">

        <h3><%= name %></h3>

        <p>Rs. <%= price %></p>

    </div>

<%
        }
    }

} catch (Exception e) {
    application.log("Product display error", e);
    out.println("Unable to load products.");
}
%>

</body>
</html>
