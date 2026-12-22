<%@ page import="java.sql.*,java.util.*" %>
<%@ page contentType="application/json;charset=UTF-8" %>

<%!
private String jsonEscape(String s) {
    if (s == null) return "";
    return s.replace("\\", "\\\\")
            .replace("\"", "\\\"")
            .replace("\n", "\\n")
            .replace("\r", "\\r")
            .replace("\t", "\\t");
}
%>

<%
response.setContentType("application/json;charset=UTF-8");

String idsText = request.getParameter("ids");
List<Integer> ids = new ArrayList<>();

if (idsText != null && !idsText.isEmpty()) {
    for (String value : idsText.split(",")) {
        try {
            int id = Integer.parseInt(value.trim());
            if (id > 0 && !ids.contains(id)) {
                ids.add(id);
            }
        } catch (NumberFormatException ignored) {
        }
    }
}

if (ids.isEmpty()) {
    out.print("[]");
} else {

    String url = "jdbc:mysql://localhost:3306/pehnawa_signup";

    String placeholders = String.join(
        ",", Collections.nCopies(ids.size(), "?")
    );

    String sql = "SELECT id, product_name, price, image_url " +
                 "FROM products WHERE id IN (" + placeholders + ")";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        try (
            Connection con = DriverManager.getConnection(url, "root", "");
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            for (int i = 0; i < ids.size(); i++) {
                ps.setInt(i + 1, ids.get(i));
            }

            try (ResultSet rs = ps.executeQuery()) {
                StringBuilder json = new StringBuilder("[");
                boolean first = true;

                while (rs.next()) {
                    if (!first) json.append(",");
                    first = false;

                    json.append("{")
                        .append("\"id\":").append(rs.getInt("id")).append(",")
                        .append("\"name\":\"").append(jsonEscape(rs.getString("product_name"))).append("\",")
                        .append("\"price\":").append(rs.getDouble("price")).append(",")
                        .append("\"image\":\"").append(jsonEscape(rs.getString("image_url"))).append("\"")
                        .append("}");
                }

                json.append("]");
                out.print(json.toString());
            }
        }

    } catch (Exception e) {
        application.log("Wishlist products error", e);
        response.setStatus(500);
        out.print("{\"error\":\"Unable to load wishlist\"}");
    }
}
%>