package com.ecommerce.servlet;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.model.OrderWithUser;
import com.ecommerce.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminOrdersServlet")
public class AdminOrdersServlet extends HttpServlet {
    private OrderDAO orderDAO = new OrderDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user != null && "admin".equals(user.getRole())) {
            // Fetch ALL orders
            List<OrderWithUser> orders = orderDAO.getAllOrders();
            request.setAttribute("orderList", orders);
            request.getRequestDispatcher("admin/orders.jsp").forward(request, response);
        } else {
            response.sendRedirect("login.jsp");
        }
    }
    // Add this method to the servlet
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user != null && "admin".equals(user.getRole())) {
            String action = request.getParameter("action");

            if ("updateStatus".equals(action)) {
                int orderId = Integer.parseInt(request.getParameter("orderId"));
                String newStatus = request.getParameter("status");

                if (orderDAO.updateOrderStatus(orderId, newStatus)) {
                    // Redirect back to the list
                    response.sendRedirect("AdminOrdersServlet?msg=Status Updated");
                } else {
                    response.sendRedirect("AdminOrdersServlet?error=Update Failed");
                }
            }
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}