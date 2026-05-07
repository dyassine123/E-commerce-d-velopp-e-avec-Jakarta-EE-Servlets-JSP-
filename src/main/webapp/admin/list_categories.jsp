<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.ecommerce.dao.CategoryDAO" %>
<%@ page import="com.ecommerce.model.Category" %>
<%@ page import="java.util.List" %>

<%
    CategoryDAO categoryDAO = new CategoryDAO();
    List<Category> categories = categoryDAO.getAllCategories();
    request.setAttribute("categories", categories);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Categories - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #1e293b;
            --accent: #3b82f6;
            --bg: #f8fafc;
            --white: #ffffff;
            --text: #0f172a;
            --border: #e2e8f0;
            --shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1);
        }

        body { font-family: 'Inter', sans-serif; background: var(--bg); color: var(--text); margin: 0; }
        main { max-width: 1000px; margin: 2rem auto; padding: 0 2rem; }
        
        .header-section { display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem; }
        h2 { font-size: 1.8rem; font-weight: 700; color: var(--primary); }

        .card { background: var(--white); padding: 1.5rem; border-radius: 1rem; box-shadow: var(--shadow); border: 1px solid var(--border); }
        
        .add-form { margin-bottom: 2rem; display: flex; gap: 2rem; align-items: flex-end; }
        .form-group { flex: 1; }
        label { display: block; margin-bottom: 0.5rem; font-weight: 500; font-size: 0.9rem; }
        input { width: 100%; padding: 0.75rem; border: 1px solid var(--border); border-radius: 0.5rem; font-family: inherit; transition: border-color 0.2s; }
        input:focus { outline: none; border-color: var(--accent); }
        
        .btn { padding: 0.75rem 1.5rem; border-radius: 0.5rem; font-weight: 600; cursor: pointer; transition: all 0.2s; border: none; text-decoration: none; display: inline-block; white-space: nowrap; }
        .btn-primary { background: var(--accent); color: white; }
        .btn-primary:hover { background: #2563eb; transform: translateY(-1px); box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); }
        
        table { width: 100%; border-collapse: collapse; margin-top: 1rem; }
        th, td { padding: 1rem; text-align: left; border-bottom: 1px solid var(--border); }
        th { font-weight: 600; color: var(--primary); }
        
        .actions { display: flex; gap: 0.5rem; }
        .btn-sm { padding: 0.4rem 0.8rem; font-size: 0.85rem; border-radius: 0.4rem; }
        .btn-edit { background: #f59e0b; color: white; }
        .btn-delete { background: #ef4444; color: white; }

        .msg { padding: 1rem; background: #dcfce7; color: #166534; border-radius: 0.5rem; margin-bottom: 1rem; }
    </style>
</head>
<body>

    <jsp:include page="/common/client/header.jsp" />

    <main>
        <div class="header-section">
            <h2>Manage Categories</h2>
            <a href="${pageContext.request.contextPath}/admin/home.jsp" class="btn btn-primary" style="background: var(--primary)">Back to Dashboard</a>
        </div>

        <c:if test="${not empty param.msg}">
            <div class="msg">${param.msg}</div>
        </c:if>

        <!-- Add Category Form -->
        <div class="card" style="margin-bottom: 2rem;">
            <form action="${pageContext.request.contextPath}/CategoryServlet" method="post" class="add-form">
                <input type="hidden" name="action" value="add">
                <div class="form-group">
                    <label for="name">New Category Name</label>
                    <input type="text" id="name" name="name" placeholder="e.g. Smartphones" required>
                </div>
                <button type="submit" class="btn btn-primary">Add Category</button>
            </form>
        </div>

        <!-- Categories Table -->
        <div class="card">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${categories}" var="c">
                        <tr>
                            <td>${c.id}</td>
                            <td>${c.name}</td>
                            <td class="actions">
                                <a href="${pageContext.request.contextPath}/CategoryServlet?action=edit&id=${c.id}" class="btn btn-sm btn-edit">Edit</a>
                                <a href="${pageContext.request.contextPath}/CategoryServlet?action=delete&id=${c.id}" class="btn btn-sm btn-delete" onclick="return confirm('Are you sure?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty categories}">
                        <tr>
                            <td colspan="3" style="text-align: center; color: #64748b;">No categories found.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </main>

</body>
</html>
