<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.ecommerce.model.Category" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Category - Admin</title>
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

        body { font-family: 'Inter', sans-serif; background: var(--bg); color: var(--text); margin: 0; display: flex; align-items: center; justify-content: center; min-height: 100vh; }
        
        .card { background: var(--white); padding: 2rem; border-radius: 1rem; box-shadow: var(--shadow); border: 1px solid var(--border); width: 100%; max-width: 400px; -webkit-animation: fadeIn 0.5s ease-out; animation: fadeIn 0.5s ease-out; }
        
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }

        h2 { font-size: 1.5rem; font-weight: 700; color: var(--primary); margin-bottom: 1.5rem; text-align: center; }

        .form-group { margin-bottom: 1.5rem; }
        label { display: block; margin-bottom: 0.5rem; font-weight: 500; font-size: 0.9rem; }
        input { width: 100%; padding: 0.75rem; border: 1px solid var(--border); border-radius: 0.5rem; font-family: inherit; box-sizing: border-box; }
        
        .btn-group { display: flex; gap: 1rem; margin-top: 2rem; }
        .btn { flex: 1; padding: 0.75rem 1.5rem; border-radius: 0.5rem; font-weight: 600; cursor: pointer; transition: all 0.2s; border: none; text-align: center; text-decoration: none; }
        .btn-primary { background: var(--accent); color: white; }
        .btn-secondary { background: var(--border); color: var(--text); }
        .btn-primary:hover { background: #2563eb; }
        .btn-secondary:hover { background: #cbd5e1; }
    </style>
</head>
<body>

    <div class="card">
        <h2>Edit Category</h2>
        <form action="${pageContext.request.contextPath}/CategoryServlet" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="${category.id}">
            
            <div class="form-group">
                <label for="name">Category Name</label>
                <input type="text" id="name" name="name" value="${category.name}" required>
            </div>

            <div class="btn-group">
                <a href="${pageContext.request.contextPath}/admin/list_categories.jsp" class="btn btn-secondary">Cancel</a>
                <button type="submit" class="btn btn-primary">Update Category</button>
            </div>
        </form>
    </div>

</body>
</html>
