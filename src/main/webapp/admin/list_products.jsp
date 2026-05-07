<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.ecommerce.dao.ProductDAO" %>
<%@ page import="com.ecommerce.model.Product" %>
<%@ page import="java.util.List" %>

<%
    ProductDAO productDAO = new ProductDAO();
    List<Product> products = productDAO.getAllProducts();
    request.setAttribute("productList", products);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Product List - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ========================================
           Admin Product List - Professional & Animated
           ======================================== */

        :root {
            --primary: #1e293b;
            --primary-light: #334155;
            --accent: #3b82f6;
            --accent-hover: #2563eb;
            --danger: #ef4444;
            --danger-hover: #dc2626;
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
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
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
            padding: 2rem;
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

        /* Header inside card */
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
        }

        .card-header h2 {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--primary);
            border-bottom: 4px solid var(--accent);
            padding-bottom: 0.3rem;
        }

        /* Add Button */
        .btn-add {
            background: var(--accent);
            color: white;
            border: none;
            padding: 0.7rem 1.5rem;
            border-radius: 2rem;
            font-weight: 600;
            font-size: 0.9rem;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 4px 10px rgba(59, 130, 246, 0.3);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .btn-add:hover {
            background: var(--accent-hover);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(59, 130, 246, 0.4);
        }

        /* Divider */
        .divider {
            border: 0;
            border-top: 2px solid var(--border);
            margin: 1.5rem 0;
        }

        /* Messages */
        .message {
            padding: 0.75rem;
            border-radius: 0.5rem;
            text-align: center;
            margin-bottom: 1rem;
            font-weight: 500;
            animation: slideInMessage 0.3s ease-out;
        }

        .message-success {
            background: #dcfce7;
            color: #166534;
            border-left: 4px solid #22c55e;
        }

        @keyframes slideInMessage {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ---------- Table ---------- */
        .table-responsive {
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.95rem;
        }

        th {
            background: var(--bg);
            padding: 1rem;
            text-align: left;
            font-weight: 600;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 0.05em;
            font-size: 0.8rem;
            border-bottom: 2px solid var(--border);
        }

        td {
            padding: 1rem;
            border-bottom: 1px solid var(--border);
            color: var(--text);
            vertical-align: middle;
        }

        tbody tr {
            transition: var(--transition);
            animation: rowFade 0.4s ease-out forwards;
            opacity: 0;
        }

        tbody tr:nth-child(1) { animation-delay: 0.05s; }
        tbody tr:nth-child(2) { animation-delay: 0.1s; }
        tbody tr:nth-child(3) { animation-delay: 0.15s; }
        tbody tr:nth-child(4) { animation-delay: 0.2s; }
        tbody tr:nth-child(5) { animation-delay: 0.25s; }
        tbody tr:nth-child(6) { animation-delay: 0.3s; }
        tbody tr:nth-child(7) { animation-delay: 0.35s; }
        tbody tr:nth-child(8) { animation-delay: 0.4s; }
        tbody tr:nth-child(9) { animation-delay: 0.45s; }
        tbody tr:nth-child(10) { animation-delay: 0.5s; }

        @keyframes rowFade {
            from { opacity: 0; transform: translateX(-10px); }
            to { opacity: 1; transform: translateX(0); }
        }

        tbody tr:hover {
            background-color: var(--bg);
            transform: scale(1.01);
            box-shadow: var(--shadow-sm);
        }

        /* Product image */
        .product-img {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 0.5rem;
            border: 1px solid var(--border);
            transition: transform var(--transition);
        }

        .product-img:hover {
            transform: scale(2);
            box-shadow: var(--shadow-md);
            z-index: 10;
            position: relative;
        }

        /* Action links */
        .action-link {
            text-decoration: none;
            font-weight: 600;
            padding: 0.3rem 0.8rem;
            border-radius: 2rem;
            transition: var(--transition);
            display: inline-block;
            margin: 0.2rem;
        }

        .action-edit {
            color: var(--accent);
            background: rgba(59, 130, 246, 0.1);
        }

        .action-edit:hover {
            background: var(--accent);
            color: white;
            transform: translateY(-2px);
        }

        .action-delete {
            color: var(--danger);
            background: rgba(239, 68, 68, 0.1);
        }

        .action-delete:hover {
            background: var(--danger);
            color: white;
            transform: translateY(-2px);
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 3rem;
            color: var(--text-light);
        }

        .empty-state p {
            font-size: 1.1rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            main { padding: 1rem; }
            .card { padding: 1.5rem; }
            .card-header { flex-direction: column; gap: 1rem; }
            th, td { padding: 0.75rem; }
        }
    </style>
</head>
<body>

<jsp:include page="/common/client/header.jsp" />

    <main>
        <div class="card">
            <div class="card-header">
                <h2>All Products</h2>
                <a href="${pageContext.request.contextPath}/admin/add_product.jsp" class="btn-add">+ Add New Product</a>
            </div>

            <hr class="divider">

            <% if(request.getParameter("msg") != null) { %>
                <div class="message message-success">
                    <%= request.getParameter("msg") %>
                </div>
            <% } %>

            <div class="table-responsive">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Image</th>
                            <th>Name</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Description</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${productList}" var="p">
                        <tr>
                            <td><strong>${p.id}</strong></td>
                            <td>
                                <img src="${pageContext.request.contextPath}/${p.imageUrl}" alt="Product" class="product-img">
                            </td>
                            <td>${p.name}</td>
                            <td>${p.categoryName != null ? p.categoryName : 'Uncategorized'}</td>
                            <td><span style="font-weight:600; color:var(--accent);">$${p.price}</span></td>
                            <td style="max-width:200px;">${p.description}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/ProductServlet?action=edit&id=${p.id}" class="action-link action-edit">Edit</a>
                                <a href="${pageContext.request.contextPath}/ProductServlet?action=delete&id=${p.id}" class="action-link action-delete" onclick="return confirm('Are you sure you want to delete this product?')">Delete</a>
                            </td>
                        </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <c:if test="${empty productList}">
                <div class="empty-state">
                    <p>No products found. Add your first product!</p>
                </div>
            </c:if>
        </div>
    </main>
</body>
</html>