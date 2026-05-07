package com.ecommerce.servlet;

import com.ecommerce.dao.UserDAO;
import com.ecommerce.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        // SMART REDIRECT LOGIC: Determine which profile page to go to
        String targetPage = "client/profile.jsp";
        if ("admin".equals(user.getRole())) {
            targetPage = "admin/profile.jsp";
        }

        String redirectUrl = targetPage + "?error=Unknown Error";

        // --- ACTION 1: UPDATE PROFILE (Username & Email) ---
        if ("updateProfile".equals(action)) {
            String username = request.getParameter("username");
            String email = request.getParameter("email");

            // 1. Update the user object
            user.setUsername(username);
            user.setEmail(email);

            // 2. Save to DB
            boolean success = userDAO.updateUser(user);

            if (success) {
                // 3. Update Session
                session.setAttribute("user", user);
                // 4. Redirect to the CORRECT profile page
                response.sendRedirect(targetPage + "?msg=Profile Updated Successfully");
            } else {
                // 5. If failed, likely Duplicate Username/Email
                response.sendRedirect(targetPage + "?error=Username or Email already taken.");
            }
        }

        // --- ACTION 2: UPDATE PASSWORD ---
        else if ("updatePassword".equals(action)) {
            String oldPassword = request.getParameter("oldPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            String errorMsg = null;

            // Validation
            if (newPassword.isEmpty() || oldPassword.isEmpty()) {
                errorMsg = "Password fields cannot be empty.";
            } else if (!newPassword.equals(confirmPassword)) {
                errorMsg = "New password and confirmation do not match.";
            } else if (!userDAO.checkPassword(user.getId(), oldPassword)) {
                errorMsg = "Old password is incorrect.";
            }

            if (errorMsg != null) {
                // Redirect to EDIT page with error
                response.sendRedirect(targetPage.replace("profile.jsp", "edit_profile.jsp") + "?error=" + errorMsg);
            } else {
                // Save Password
                if (userDAO.updatePassword(user.getId(), newPassword)) {
                    response.sendRedirect(targetPage + "?msg=Password Changed Successfully");
                } else {
                    response.sendRedirect(targetPage + "?error=Failed to update password");
                }
            }
        }
    }
}