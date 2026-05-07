<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.ecommerce.dao.CategoryDAO" %>
<%@ page import="com.ecommerce.model.Category" %>
<%@ page import="java.util.List" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
    CategoryDAO catDAO = new CategoryDAO();
    List<Category> allCategories = catDAO.getAllCategories();
    request.setAttribute("allCategories", allCategories);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Product - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ========================================
           Edit Product Page - Professional & Animated
           ======================================== */

        :root {
            --primary: #1e293b;
            --primary-light: #334155;
            --accent: #3b82f6;
            --accent-hover: #2563eb;
            --bg: #f8fafc;
            --white: #ffffff;
            --text: #0f172a;
            --text-light: #475569;
            --border: #e2e8f0;
            --shadow-sm: 0 4px 6px -1px rgb(0 0 0 / 0.05);
            --shadow-md: 0 10px 15px -3px rgb(0 0 0 / 0.1);
            --shadow-lg: 0 20px 25px -5px rgb(0 0 0 / 0.1);
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg);
            color: var(--text);
            line-height: 1.6;
        }

        /* ---------- Header ---------- */
        header {
            background: var(--white);
            box-shadow: var(--shadow-sm);
            padding: 1rem 5%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 50;
            animation: slideDown 0.5s ease-out;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            letter-spacing: -0.5px;
        }

        nav {
            display: flex;
            gap: 2rem;
        }

        nav a {
            text-decoration: none;
            color: var(--text);
            font-weight: 500;
            transition: color var(--transition);
            position: relative;
        }

        nav a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -4px;
            left: 0;
            background-color: var(--accent);
            transition: width var(--transition);
        }

        nav a:hover {
            color: var(--accent);
        }

        nav a:hover::after {
            width: 100%;
        }

        /* ---------- Main Content ---------- */
        main {
            min-height: calc(100vh - 80px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem;
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideDown {
            from { transform: translateY(-100%); }
            to { transform: translateY(0); }
        }

        /* ---------- Card ---------- */
        .card {
            background: var(--white);
            border-radius: 1.5rem;
            box-shadow: var(--shadow-lg);
            padding: 2.5rem;
            width: 100%;
            max-width: 500px;
            border: 1px solid var(--border);
            transition: var(--transition);
            animation: cardPop 0.6s cubic-bezier(0.2, 0.9, 0.3, 1);
        }

        @keyframes cardPop {
            0% { opacity: 0; transform: scale(0.95) translateY(20px); }
            100% { opacity: 1; transform: scale(1) translateY(0); }
        }

        .card:hover {
            box-shadow: var(--shadow-lg), 0 0 0 2px var(--accent);
        }

        .card h2 {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 1.5rem;
            text-align: center;
            border-bottom: 4px solid var(--accent);
            padding-bottom: 0.5rem;
            display: inline-block;
            width: auto;
            margin-left: auto;
            margin-right: auto;
        }

        /* ---------- Form ---------- */
        .form-group {
            margin-bottom: 1.5rem;
            animation: slideUpFade 0.4s ease-out forwards;
            opacity: 0;
        }

        .form-group:nth-child(1) { animation-delay: 0.1s; }
        .form-group:nth-child(2) { animation-delay: 0.15s; }
        .form-group:nth-child(3) { animation-delay: 0.2s; }
        .form-group:nth-child(4) { animation-delay: 0.25s; }
        .form-group:nth-child(5) { animation-delay: 0.3s; }

        @keyframes slideUpFade {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        label {
            display: block;
            font-weight: 600;
            font-size: 0.9rem;
            color: var(--text);
            margin-bottom: 0.5rem;
        }

        input[type="text"],
        input[type="number"],
        input[type="file"],
        select,
        textarea {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 2px solid var(--border);
            border-radius: 0.75rem;
            font-size: 1rem;
            transition: var(--transition);
            background: var(--white);
            font-family: inherit;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        input[type="file"]:focus,
        select:focus,
        textarea:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.2);
            transform: scale(1.02);
        }

        input[type="text"]:hover,
        input[type="number"]:hover,
        input[type="file"]:hover,
        select:hover,
        textarea:hover {
            border-color: var(--accent-hover);
        }

        /* Style file input to be consistent */
        input[type="file"] {
            padding: 0.5rem;
            background: var(--bg);
        }

        small {
            display: block;
            margin-top: 0.25rem;
            color: var(--text-light);
            font-size: 0.8rem;
        }

        /* Current image preview */
        .current-image {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-top: 0.5rem;
        }

        .current-image img {
            width: 80px;
            height: 80px;
            object-fit: contain;
            border-radius: 0.5rem;
            border: 1px solid var(--border);
            background: var(--bg);
            transition: transform var(--transition);
        }

        .current-image img:hover {
            transform: scale(1.5);
            box-shadow: var(--shadow-md);
            z-index: 10;
        }

        /* ---------- Button ---------- */
        .btn {
            width: 100%;
            background: var(--accent);
            color: white;
            border: none;
            padding: 0.9rem;
            border-radius: 0.75rem;
            font-weight: 700;
            font-size: 1rem;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 4px 10px rgba(59, 130, 246, 0.3);
            position: relative;
            overflow: hidden;
            margin-top: 1rem;
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.3);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .btn:hover::before {
            width: 300px;
            height: 300px;
        }

        .btn:hover {
            background: var(--accent-hover);
            transform: translateY(-2px) scale(1.02);
            box-shadow: 0 6px 15px rgba(59, 130, 246, 0.4);
        }

        .btn:active {
            transform: translateY(0);
        }

        /* ---------- Responsive ---------- */
        @media (max-width: 480px) {
            .card {
                padding: 1.5rem;
            }
            .card h2 {
                font-size: 1.6rem;
            }
            header {
                padding: 0.8rem 1rem;
            }
        }
    </style>
</head>
<body>

    <header>
        <div class="logo">Admin Panel</div>
        <nav>
            <a href="${pageContext.request.contextPath}/admin/list_products.jsp">Back to Products</a>
        </nav>
    </header>

    <main>
        <div class="card">
            <h2>Edit Product</h2>

            <form action="${pageContext.request.contextPath}/ProductServlet" method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="${product.id}">

                <div class="form-group">
                    <label for="name">Product Name</label>
                    <input type="text" id="name" name="name" value="${product.name}" required>
                </div>

                <div class="form-group">
                    <label for="categoryId">Category</label>
                    <select id="categoryId" name="categoryId" required>
                        <option value="">Select a Category</option>
                        <c:forEach items="${allCategories}" var="c">
                            <option value="${c.id}" ${product.categoryId == c.id ? 'selected' : ''}>${c.name}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="price">Price ($)</label>
                    <input type="number" step="0.01" id="price" name="price" value="${product.price}" required>
                </div>

                <div class="form-group">
                    <label>Current Image</label>
                    <div class="current-image">
                        <img src="${pageContext.request.contextPath}/${product.imageUrl}" alt="Current product image">
                    </div>
                </div>

                <div class="form-group">
                    <label for="productImage">New Image File (Optional)</label>
                    <input type="file" id="productImage" name="productImage" accept="image/*">
                    <small>Leave empty to keep current image</small>
                </div>

                <div class="form-group">
                    <label for="description">Description</label>
                    <textarea id="description" name="description" rows="5" required>${product.description}</textarea>
                </div>

                <button type="submit" class="btn">Update Product</button>
                <a href="${pageContext.request.contextPath}/admin/list_products.jsp" class="btn btn-secondary">Cancel</a>
            </form>
        </div>
    </main>

</body>
</html>