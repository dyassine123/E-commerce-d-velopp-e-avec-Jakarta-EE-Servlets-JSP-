package com.ecommerce.servlet;

import com.ecommerce.dao.CartDAO;
import com.ecommerce.dao.OrderDAO;
import com.ecommerce.model.CartItem;
import com.ecommerce.model.Order;
import com.ecommerce.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();
    private OrderDAO orderDAO = new OrderDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Fetch Cart Items for the Summary
        List<CartItem> cartItems = cartDAO.getCartItems(user.getId());
        double grandTotal = 0;
        for (CartItem item : cartItems) {
            grandTotal += item.getTotalPrice();
        }

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("grandTotal", grandTotal);
        request.getRequestDispatcher("client/checkout.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 1. Get Cart and Calculate Total
        List<CartItem> cartItems = cartDAO.getCartItems(user.getId());
        double grandTotal = 0;
        for (CartItem item : cartItems) {
            grandTotal += item.getTotalPrice();
        }

        // 2. Create the Order
        Order order = new Order(user.getId(), grandTotal, "Pending");
        int orderId = orderDAO.createOrder(order);

        // 3. Add Items to Order Items Table
        if (orderId > 0) {
            orderDAO.addOrderItems(orderId, cartItems);

            // 4. Clear the Cart
            cartDAO.clearCart(user.getId());

            // 5. Redirect to Success Page
            response.sendRedirect("client/order_success.jsp?orderId=" + orderId);
        } else {
            response.sendRedirect("client/cart.jsp?error=Order Failed");
        }
    }
}
