package com.ecommerce.model;
import java.util.Date;

public class OrderWithUser extends Order { // Extend Order to reuse fields
    private String username; // Client Name

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
}
