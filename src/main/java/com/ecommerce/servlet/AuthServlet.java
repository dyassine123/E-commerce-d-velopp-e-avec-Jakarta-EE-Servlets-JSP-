package com.ecommerce.servlet;



import com.ecommerce.dao.UserDAO;
import com.ecommerce.model.User;

// IMPORTS FOR TOMCAT 10
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equals(action)) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            User user = userDAO.validate(username, password);

            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                if ("admin".equals(user.getRole())) {
                    response.sendRedirect("admin/home.jsp");
                } else {
                    response.sendRedirect("client/home.jsp");
                }
            } else {
                response.sendRedirect("login.jsp?error=Invalid Credentials");
            }

        } else if ("signup".equals(action)) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String email = request.getParameter("email");

            User newUser = new User(username, password, email, "client");

            if (userDAO.register(newUser)) {
                response.sendRedirect("login.jsp?success=Registered successfully");
            } else {
                response.sendRedirect("signup.jsp?error=Registration failed");
            }
        }
    }
}
