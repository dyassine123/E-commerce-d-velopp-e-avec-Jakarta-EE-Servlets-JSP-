package com.ecommerce.model;

public class CartItem {
    private int cartId; // The ID of the row in the cart table (for deletion)
    private Product product; // The product object (name, price, image)
    private int quantity;

    // Constructor
    public CartItem(int cartId, Product product, int quantity) {
        this.cartId = cartId;
        this.product = product;
        this.quantity = quantity;
    }

    // Getters and Setters
    public int getCartId() { return cartId; }
    public void setCartId(int cartId) { this.cartId = cartId; }
    public Product getProduct() { return product; }
    public void setProduct(Product product) { this.product = product; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    // Helper method to calculate total price for this item
    public double getTotalPrice() {
        return product.getPrice() * quantity;
    }
}