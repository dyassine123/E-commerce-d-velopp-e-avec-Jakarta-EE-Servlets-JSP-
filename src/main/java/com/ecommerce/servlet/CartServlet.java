package com.ecommerce.servlet;

import com.ecommerce.dao.CartDAO;
import com.ecommerce.model.CartItem;
import com.ecommerce.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    private CartDAO cartDAO = new CartDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user != null && "add".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            cartDAO.addToCart(user.getId(), productId); // This now handles quantity updates automatically
            System.out.println("DEBUG: Item added, redirecting to Cart...");
            response.sendRedirect(request.getContextPath() + "/CartServlet");
        } else {
            response.sendRedirect("login.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if ("delete".equals(action)) {
            int cartId = Integer.parseInt(request.getParameter("cartId"));
            cartDAO.removeFromCart(cartId);
            response.sendRedirect("CartServlet?action=view");

        } else if ("increase".equals(action)) {
            int cartId = Integer.parseInt(request.getParameter("cartId"));
            cartDAO.updateQuantity(cartId, 1);
            response.sendRedirect("CartServlet?action=view");

        } else if ("decrease".equals(action)) {
            int cartId = Integer.parseInt(request.getParameter("cartId"));
            cartDAO.updateQuantity(cartId, -1);
            response.sendRedirect("CartServlet?action=view");

        } else {
            // View Cart
            List<CartItem> cartItems = cartDAO.getCartItems(user.getId());
            request.setAttribute("cartItems", cartItems);

            // Calculate Grand Total
            double grandTotal = 0;
            for (CartItem item : cartItems) {
                grandTotal += item.getTotalPrice();
            }
            request.setAttribute("grandTotal", grandTotal);

            request.getRequestDispatcher("client/cart.jsp").forward(request, response);
        }
    }
}