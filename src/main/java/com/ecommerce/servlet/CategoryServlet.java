package com.ecommerce.servlet;

import com.ecommerce.dao.CategoryDAO;
import com.ecommerce.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/CategoryServlet")
public class CategoryServlet extends HttpServlet {
    private CategoryDAO categoryDAO = new CategoryDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            categoryDAO.deleteCategory(id);
            response.sendRedirect("admin/list_categories.jsp?msg=Category Deleted");
        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Category c = categoryDAO.getCategoryById(id);
            request.setAttribute("category", c);
            request.getRequestDispatcher("admin/edit_category.jsp").forward(request, response);
        } else {
            response.sendRedirect("admin/list_categories.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            String name = request.getParameter("name");
            Category c = new Category(name);
            categoryDAO.addCategory(c);
            response.sendRedirect("admin/list_categories.jsp?msg=Category Added");
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            Category c = new Category(id, name);
            categoryDAO.updateCategory(c);
            response.sendRedirect("admin/list_categories.jsp?msg=Category Updated");
        }
    }
}
