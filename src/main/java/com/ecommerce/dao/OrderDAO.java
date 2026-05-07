package com.ecommerce.dao;

import com.ecommerce.model.CartItem;
import com.ecommerce.model.Order;
import com.ecommerce.model.OrderWithUser;
import com.ecommerce.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    // 1. CREATE ORDER (Returns the Order ID)
    public int createOrder(Order order) {
        int orderId = 0;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);
            ps.setInt(1, order.getUserId());
            ps.setDouble(2, order.getTotalAmount());
            ps.setString(3, order.getStatus());
            ps.executeUpdate();

            // Get the generated ID
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                orderId = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderId;
    }

    // 2. ADD ITEMS TO ORDER
    public void addOrderItems(int orderId, List<CartItem> cartItems) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            for (CartItem item : cartItems) {
                ps.setInt(1, orderId);
                ps.setInt(2, item.getProduct().getId());
                ps.setInt(3, item.getQuantity());
                ps.setDouble(4, item.getProduct().getPrice()); // Save price now in case it changes later
                ps.addBatch();
            }
            ps.executeBatch(); // Efficiently insert all items
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    // Add this method to your existing OrderDAO class
    public List<Order> getUserOrders(int userId) {
        List<Order> orders = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setTotalAmount(rs.getDouble("total_amount"));
                o.setStatus(rs.getString("status"));
                o.setOrderDate(rs.getTimestamp("order_date")); // Use Timestamp
                orders.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }

    // NEW: Get All Orders for Admin (Joining Users to see names)
    public List<OrderWithUser> getAllOrders() {
        List<OrderWithUser> list = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT orders.id, orders.user_id, orders.total_amount, orders.order_date, orders.status, users.username " +
                    "FROM orders JOIN users ON orders.user_id = users.id " +
                    "ORDER BY orders.order_date DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                OrderWithUser item = new OrderWithUser();
                item.setId(rs.getInt("id"));
                item.setUserId(rs.getInt("user_id"));
                item.setTotalAmount(rs.getDouble("total_amount"));
                item.setOrderDate(rs.getTimestamp("order_date"));
                item.setStatus(rs.getString("status"));
                item.setUsername(rs.getString("username")); // Client Name
                list.add(item);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    // Add this method to OrderDAO
    public boolean updateOrderStatus(int orderId, String status) {
        boolean statusSuccess = false;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE orders SET status = ? WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, orderId);
            int rows = ps.executeUpdate();
            if (rows > 0) statusSuccess = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return statusSuccess;
    }
    // Add this method to OrderDAO class
    public int countAllOrders() {
        int count = 0;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM orders";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }
}