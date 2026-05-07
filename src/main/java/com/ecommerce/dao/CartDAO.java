package com.ecommerce.dao;

import com.ecommerce.model.CartItem;
import com.ecommerce.model.Product;
import com.ecommerce.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    // 1. ADD TO CART (Explicitly sets quantity to 1)
    public void addToCart(int userId, int productId) {
        try {
            Connection con = DBConnection.getConnection();

            // Step 1: Check if product is already in user's cart
            String checkSql = "SELECT id, quantity FROM cart WHERE user_id = ? AND product_id = ?";
            PreparedStatement psCheck = con.prepareStatement(checkSql);
            psCheck.setInt(1, userId);
            psCheck.setInt(2, productId);
            ResultSet rs = psCheck.executeQuery();

            if (rs.next()) {
                // Product exists -> UPDATE Quantity (+1)
                String updateSql = "UPDATE cart SET quantity = quantity + 1 WHERE id = ?";
                PreparedStatement psUpdate = con.prepareStatement(updateSql);
                psUpdate.setInt(1, rs.getInt("id"));
                psUpdate.executeUpdate();
                System.out.println("Quantity Increased");
            } else {
                // Product does not exist -> INSERT with quantity = 1
                // Changed to explicitly include quantity = 1
                String insertSql = "INSERT INTO cart (user_id, product_id, quantity) VALUES (?, ?, 1)";
                PreparedStatement psInsert = con.prepareStatement(insertSql);
                psInsert.setInt(1, userId);
                psInsert.setInt(2, productId);
                psInsert.executeUpdate();
                System.out.println("New Item Added with Quantity 1");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 2. UPDATE QUANTITY (Handles Auto-Delete if quantity reaches 0)
    public void updateQuantity(int cartId, int change) {
        try {
            Connection con = DBConnection.getConnection();

            // Special Logic for Decreasing (-1)
            if (change < 0) {
                // 1. Try to decrease quantity ONLY if quantity > 1
                String sql = "UPDATE cart SET quantity = quantity - 1 WHERE id = ? AND quantity > 1";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, cartId);
                int rows = ps.executeUpdate();

                // 2. If 0 rows were updated, it means quantity was already 1.
                //    So we should DELETE the item instead.
                if (rows == 0) {
                    String deleteSql = "DELETE FROM cart WHERE id = ?";
                    PreparedStatement psDel = con.prepareStatement(deleteSql);
                    psDel.setInt(1, cartId);
                    psDel.executeUpdate();
                    System.out.println("Item removed (Quantity reached 0)");
                }

            } else {
                // Just increase normally
                String sql = "UPDATE cart SET quantity = quantity + 1 WHERE id = ?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, cartId);
                ps.executeUpdate();
                System.out.println("Quantity Increased");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // 3. GET CART ITEMS (Unchanged)
    public List<CartItem> getCartItems(int userId) {
        List<CartItem> cartItems = new ArrayList<>();
        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT cart.id as cart_id, cart.quantity, products.* " +
                    "FROM cart JOIN products ON cart.product_id = products.id " +
                    "WHERE cart.user_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setPrice(rs.getDouble("price"));
                p.setImageUrl(rs.getString("image"));
                p.setDescription(rs.getString("description"));

                int cartId = rs.getInt("cart_id");
                int quantity = rs.getInt("quantity");

                CartItem item = new CartItem(cartId, p, quantity);
                cartItems.add(item);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return cartItems;
    }

    // 4. REMOVE FROM CART (Unchanged)
    public boolean removeFromCart(int cartId) {
        boolean status = false;
        try {
            Connection con = DBConnection.getConnection();
            String sql = "DELETE FROM cart WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, cartId);
            int rows = ps.executeUpdate();
            if (rows > 0) status = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
    // Add this method at the end of CartDAO
    public void clearCart(int userId) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "DELETE FROM cart WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}