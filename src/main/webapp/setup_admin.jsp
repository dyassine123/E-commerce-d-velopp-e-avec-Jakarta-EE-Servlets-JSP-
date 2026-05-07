<%@ page import="com.ecommerce.util.DBConnection" %>
<%@ page import="org.mindrot.jbcrypt.BCrypt" %>
<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Admin Setup</title></head>
<body style="font-family: sans-serif; padding: 20px; line-height: 1.6;">
<%
    String username = "admin";
    String password = "admin123";
    String email = "admin@example.com";
    String role = "admin";

    try (Connection con = DBConnection.getConnection()) {
        // 1. Check if admin already exists
        PreparedStatement checkPs = con.prepareStatement("SELECT * FROM users WHERE username = ?");
        checkPs.setString(1, username);
        ResultSet rs = checkPs.executeQuery();

        if (rs.next()) {
            out.print("<h3 style='color: orange;'>User 'admin' already exists!</h3>");
            out.print("<p>If you forgot the password, use <a href='fix_admin.jsp'>fix_admin.jsp</a> to reset it to 'admin123'.</p>");
        } else {
            // 2. Insert new admin
            String hashed = BCrypt.hashpw(password, BCrypt.gensalt());
            String sql = "INSERT INTO users (username, password, email, role) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, hashed);
            ps.setString(3, email);
            ps.setString(4, role);
            
            ps.executeUpdate();
            out.print("<h3 style='color: green;'>✅ Admin account created successfully!</h3>");
            out.print("<div style='background: #f0f0f0; padding: 10px; border-radius: 5px;'>");
            out.print("<strong>Username:</strong> admin<br>");
            out.print("<strong>Password:</strong> admin123");
            out.print("</div>");
            out.print("<p><a href='login.jsp'>Go to Login Page</a></p>");
        }
    } catch (Exception e) {
        out.print("<h3 style='color: red;'>❌ Error: " + e.getMessage() + "</h3>");
        e.printStackTrace();
    }
%>
</body>
</html>
