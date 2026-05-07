package com.ecommerce.servlet;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;

// CRITICAL: Required for file uploads
@MultipartConfig(maxFileSize = 16177215)
@WebServlet("/ProductServlet")
public class ProductServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("DEBUG: doGet called");
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            productDAO.deleteProduct(id);
            response.sendRedirect("admin/list_products.jsp?msg=Deleted Successfully");
        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Product p = productDAO.getProductById(id);
            request.setAttribute("product", p);
            request.getRequestDispatcher("admin/edit_product.jsp").forward(request, response);
        } else {
            response.sendRedirect("admin/list_products.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("DEBUG: doPost called");

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            try {
                // 1. Get Text Fields
                String name = request.getParameter("name");
                double price = Double.parseDouble(request.getParameter("price"));
                String desc = request.getParameter("description");

                System.out.println("DEBUG: Data received - " + name + ", " + price);

                // 2. Get Image File
                Part part = request.getPart("productImage");
                String fileName = part.getSubmittedFileName();

                System.out.println("DEBUG: Filename = " + fileName);

                // --- FIX: Remove spaces from filename ---
                if (fileName != null && !fileName.isEmpty()) {
                    fileName = fileName.replace(" ", "_");
                }

                // 3. Create Upload Folder if it doesn't exist
                // We use your specific path for SmartTomcat
                String savePath = getServletContext().getRealPath("/uploads");

                File fileDir = new File(savePath);
                if (!fileDir.exists()) {
                    fileDir.mkdir();
                    System.out.println("DEBUG: Created folder " + savePath);
                }

                // 4. Save Image
                String finalPath = savePath + File.separator + fileName;
                part.write(finalPath);
                System.out.println("DEBUG: Image saved to " + finalPath);

                // 5. Prepare path for Database (Just "uploads/filename.jpg")
                String imageDbPath = "uploads/" + fileName;

                // 6. Save to DB
                int categoryId = Integer.parseInt(request.getParameter("categoryId"));
                Product p = new Product(name, price, imageDbPath, desc, categoryId);
                productDAO.addProduct(p);
                System.out.println("DEBUG: Product added to DB with image: " + imageDbPath + " and category: " + categoryId);

                // 7. Redirect
                response.sendRedirect("admin/list_products.jsp?msg=Added Successfully");

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("admin/list_products.jsp?msg=Error occurred");
            }
        }

        // UPDATE LOGIC
        else if ("update".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String name = request.getParameter("name");
                double price = Double.parseDouble(request.getParameter("price"));
                String desc = request.getParameter("description");
                int categoryId = Integer.parseInt(request.getParameter("categoryId"));

                Part part = request.getPart("productImage");
                String fileName = part.getSubmittedFileName();
                String imageDbPath = "";

                // Check if user uploaded a new file
                if (fileName != null && !fileName.isEmpty()) {
                    // Remove spaces from filename
                    fileName = fileName.replace(" ", "_");

                    // Use the SAME Hardcoded Path to ensure files are in the same folder
                    String savePath = getServletContext().getRealPath("/uploads");
                    File fileDir = new File(savePath);
                    if (!fileDir.exists()) fileDir.mkdir();

                    String finalPath = savePath + File.separator + fileName;
                    part.write(finalPath);
                    imageDbPath = "uploads/" + fileName;
                } else {
                    // Keep old image from database
                    Product oldProduct = productDAO.getProductById(id);
                    imageDbPath = oldProduct.getImageUrl();
                }

                Product p = new Product(id, name, price, imageDbPath, desc, categoryId);
                productDAO.updateProduct(p);
                response.sendRedirect("admin/list_products.jsp?msg=Updated Successfully");

            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("admin/list_products.jsp?msg=Error occurred");
            }
        }
    }
}