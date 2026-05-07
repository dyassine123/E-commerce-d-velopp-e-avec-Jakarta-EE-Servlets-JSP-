<%@ page import="com.ecommerce.util.DBConnection" %>
<%@ page import="org.mindrot.jbcrypt.BCrypt" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Repair Admin Password</title>
</head>
<body>
<%
    String adminPass = "admin123";
    try (Connection con = DBConnection.getConnection()) {
        String hashed = BCrypt.hashpw(adminPass, BCrypt.gensalt());
        String sql = "UPDATE users SET password = ? WHERE username = 'admin'";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, hashed);
        int rows = ps.executeUpdate();
        if (rows > 0) {
            out.print("<h3>Admin password updated successfully to 'admin123'!</h3>");
            out.print("<p>You can now <a href='login.jsp'>Login here</a>.</p>");
        } else {
            out.print("<h3>Admin user not found in database.</h3>");
            out.print("<p>Please make sure you have an 'admin' user in your database first.</p>");
        }
    } catch (Exception e) {
        out.print("<h3>Error: " + e.getMessage() + "</h3>");
        e.printStackTrace();
    }
%>
</body>
</html>
