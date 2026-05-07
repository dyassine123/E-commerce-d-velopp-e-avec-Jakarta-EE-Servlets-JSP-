<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.ecommerce.dao.ProductDAO" %>
<%@ page import="com.ecommerce.model.Product" %>
<%@ page import="java.util.List" %>
<%@ page import="com.ecommerce.dao.CategoryDAO" %>
<%@ page import="com.ecommerce.model.Category" %>

<%
    ProductDAO productDAO = new ProductDAO();
    CategoryDAO categoryDAO = new CategoryDAO();
    List<Category> categories = categoryDAO.getAllCategories();
    List<Product> products;

    String searchQuery = request.getParameter("search");
    String categoryIdStr = request.getParameter("categoryId");
    String displaySearch = "";
    int categoryId = 0;

    if (categoryIdStr != null && !categoryIdStr.isEmpty()) {
        categoryId = Integer.parseInt(categoryIdStr);
        products = productDAO.getProductsByCategory(categoryId);
    } else if (searchQuery != null && !searchQuery.trim().isEmpty()) {
        products = productDAO.searchProducts(searchQuery);
        displaySearch = searchQuery;
    } else {
        products = productDAO.getAllProducts();
    }

    request.setAttribute("categories", categories);
    request.setAttribute("productList", products);
    request.setAttribute("searchQuery", displaySearch);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Modern E-Shop</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ========================================
           Modern E-Commerce - Enhanced Animations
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
            --transition-slow: all 0.6s cubic-bezier(0.4, 0, 0.2, 1);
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
            overflow-x: hidden;
        }

        /* ---------- Header ---------- */
        header {
            background: var(--white);
            box-shadow: var(--shadow-sm);
            position: sticky;
            top: 0;
            z-index: 50;
            animation: slideDown 0.5s ease-out;
        }

        /* ---------- Hero Section with Floating Animation ---------- */
        .hero {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
            color: white;
            padding: 5rem 2rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.15) 0%, transparent 60%);
            animation: rotate 25s linear infinite;
            pointer-events: none;
        }

        .hero::after {
            content: '';
            position: absolute;
            bottom: -20%;
            right: -10%;
            width: 300px;
            height: 300px;
            background: rgba(255,255,255,0.05);
            border-radius: 50%;
            animation: float 10s ease-in-out infinite;
        }

        @keyframes rotate {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @keyframes float {
            0%, 100% { transform: translateY(0) translateX(0); }
            50% { transform: translateY(-30px) translateX(20px); }
        }

        .hero h1 {
            font-size: clamp(2rem, 5vw, 3rem);
            font-weight: 700;
            margin-bottom: 2rem;
            letter-spacing: -0.02em;
            animation: fadeUpScale 0.8s cubic-bezier(0.2, 0.9, 0.3, 1) forwards;
            opacity: 0;
            position: relative;
            z-index: 2;
        }

        @keyframes fadeUpScale {
            0% { opacity: 0; transform: translateY(30px) scale(0.95); }
            100% { opacity: 1; transform: translateY(0) scale(1); }
        }

        /* Search Bar */
        .search-wrapper {
            max-width: 600px;
            margin: 0 auto;
            animation: slideUpFade 0.8s 0.2s forwards;
            opacity: 0;
            position: relative;
            z-index: 2;
        }

        @keyframes slideUpFade {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        .search-form {
            display: flex;
            background: var(--white);
            border-radius: 9999px;
            padding: 0.25rem;
            box-shadow: var(--shadow-md);
            transition: var(--transition);
            transform-origin: center;
        }

        .search-form:focus-within {
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.5);
            transform: scale(1.02);
        }

        .search-input {
            flex: 1;
            border: none;
            padding: 1rem 1.5rem;
            border-radius: 9999px;
            font-size: 1rem;
            outline: none;
            background: transparent;
            color: var(--text);
            transition: var(--transition);
        }

        .search-input:focus {
            padding-left: 2rem;
        }

        .search-btn {
            background: var(--accent);
            color: white;
            border: none;
            padding: 0.75rem 2rem;
            border-radius: 9999px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 4px 10px rgba(59, 130, 246, 0.3);
            position: relative;
            overflow: hidden;
        }

        .search-btn::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255,255,255,0.3);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .search-btn:hover::before {
            width: 300px;
            height: 300px;
        }

        .search-btn:hover {
            background: var(--accent-hover);
            transform: scale(1.05);
            box-shadow: 0 6px 15px rgba(59, 130, 246, 0.4);
        }

        /* ---------- Main Content ---------- */
        .main-content {
            max-width: 1280px;
            margin: 3rem auto;
            padding: 0 2rem;
        }

        .section-title {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 2.5rem;
            border-bottom: 4px solid var(--accent);
            padding-bottom: 0.5rem;
            display: inline-block;
            animation: slideInLeft 0.6s ease-out;
        }

        @keyframes slideInLeft {
            0% { opacity: 0; transform: translateX(-30px); }
            100% { opacity: 1; transform: translateX(0); }
        }

        /* Product Grid */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 2rem;
            animation: fadeIn 1s ease-out;
        }

        @keyframes fadeIn {
            0% { opacity: 0; }
            100% { opacity: 1; }
        }

        /* Product Card */
        .product-card {
            background: var(--white);
            border-radius: 1rem;
            overflow: hidden;
            box-shadow: var(--shadow-sm);
            transition: var(--transition);
            border: 1px solid var(--border);
            display: flex;
            flex-direction: column;
            animation: cardPop 0.6s cubic-bezier(0.2, 0.9, 0.3, 1) forwards;
            opacity: 0;
            transform: translateY(20px);
            position: relative;
        }

        .product-card::before {
            content: '';
            position: absolute;
            inset: 0;
            border-radius: 1rem;
            padding: 2px;
            background: linear-gradient(135deg, transparent, var(--accent), transparent);
            -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
            mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
            -webkit-mask-composite: xor;
            mask-composite: exclude;
            opacity: 0;
            transition: opacity 0.4s;
        }

        .product-card:hover::before {
            opacity: 1;
        }

        .product-card:nth-child(odd) { animation-delay: 0.1s; }
        .product-card:nth-child(even) { animation-delay: 0.2s; }

        @keyframes cardPop {
            0% { opacity: 0; transform: translateY(20px) scale(0.95); }
            100% { opacity: 1; transform: translateY(0) scale(1); }
        }

        .product-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: var(--shadow-lg);
            border-color: var(--accent);
        }

        .image-wrapper {
            height: 220px;
            overflow: hidden;
            background: #f1f5f9;
            position: relative;
        }

        .image-wrapper::after {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            transition: left 0.6s;
        }

        .product-card:hover .image-wrapper::after {
            left: 100%;
        }

        .product-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.8s cubic-bezier(0.2, 0.9, 0.3, 1);
        }

        .product-card:hover .product-img {
            transform: scale(1.15) rotate(2deg);
        }

        .card-content {
            padding: 1.5rem;
            display: flex;
            flex-direction: column;
            flex: 1;
        }

        .product-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--primary);
            margin-bottom: 0.5rem;
            transition: color 0.2s;
        }

        .product-card:hover .product-title {
            color: var(--accent);
        }

        .product-desc {
            font-size: 0.9rem;
            color: var(--text-light);
            margin-bottom: 1rem;
            line-height: 1.5;
            flex: 1;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .card-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px solid var(--border);
            padding-top: 1rem;
            animation: fadeIn 0.4s 0.3s backwards;
        }

        .price {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--accent);
            transition: transform 0.2s;
        }

        .product-card:hover .price {
            transform: scale(1.1);
        }

        .btn-add {
            background: var(--primary);
            color: white;
            border: none;
            padding: 0.6rem 1.2rem;
            border-radius: 9999px;
            font-weight: 600;
            font-size: 0.85rem;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
        }

        .btn-add::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255,255,255,0.3);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .btn-add:hover::before {
            width: 300px;
            height: 300px;
        }

        .btn-add:hover {
            background: var(--accent);
            transform: translateY(-2px) scale(1.05);
            box-shadow: 0 4px 10px rgba(59, 130, 246, 0.3);
        }

        /* Empty State */
        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 4rem 2rem;
            background: var(--white);
            border-radius: 1rem;
            box-shadow: var(--shadow-sm);
            border: 1px solid var(--border);
            animation: bounceIn 0.8s;
        }

        @keyframes bounceIn {
            0% { opacity: 0; transform: scale(0.3); }
            50% { opacity: 1; transform: scale(1.05); }
            70% { transform: scale(0.9); }
            100% { transform: scale(1); }
        }

        .empty-state h3 {
            font-size: 1.8rem;
            color: var(--primary);
            margin-bottom: 1rem;
        }

        .empty-state p {
            color: var(--text-light);
            margin-bottom: 1.5rem;
        }

        .empty-state .btn-add {
            display: inline-block;
            text-decoration: none;
            padding: 0.8rem 2rem;
        }

        /* Loading Animation (if you ever have a loading state) */
        .loading-spinner {
            display: flex;
            justify-content: center;
            padding: 3rem;
        }

        .spinner {
            width: 50px;
            height: 50px;
            border: 5px solid var(--border);
            border-top-color: var(--accent);
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* Responsive */
        @media (max-width: 640px) {
            .hero { padding: 3rem 1rem; }
            .main-content { padding: 0 1rem; }
            .search-form { flex-direction: column; border-radius: 2rem; }
            .search-input { border-radius: 2rem; text-align: center; }
            .search-btn { border-radius: 2rem; margin-top: 0.5rem; }
            .product-grid { gap: 1rem; }
        }
    </style>
</head>
<body>

<jsp:include page="/common/client/header.jsp" />

    <div class="hero">
        <h1>Discover Your Next Favorite Thing</h1>
        <div class="search-wrapper">
            <form action="${pageContext.request.contextPath}/client/home.jsp" method="get" class="search-form">
                <input type="text" name="search" class="search-input" placeholder="Search for products..." value="${searchQuery}">
                <button type="submit" class="search-btn">Search</button>
            </form>
        </div>
    </div>

    <main class="main-content">
        <c:choose>
            <c:when test="${not empty searchQuery}">
                <h2 class="section-title">Results for "<c:out value="${searchQuery}"/>"</h2>
            </c:when>
            <c:otherwise>
                <h2 class="section-title">Featured Products</h2>
            </c:otherwise>
        </c:choose>

        <div class="product-grid">
            <c:choose>
                <c:when test="${empty productList}">
                    <div class="empty-state">
                        <h3>No products found</h3>
                        <p>Try a different search term or browse all products.</p>
                        <a href="${pageContext.request.contextPath}/client/home.jsp" class="btn-add">View All</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${productList}" var="p">
                        <div class="product-card">
                            <div class="image-wrapper">
                                <img src="${pageContext.request.contextPath}/${p.imageUrl}" alt="${p.name}" class="product-img">
                            </div>
                            <div class="card-content">
                                <h3 class="product-title">${p.name}</h3>
                                <p class="product-desc">${p.description}</p>
                                <div class="card-footer">
                                    <span class="price">$${p.price}</span>
                                    <form action="${pageContext.request.contextPath}/CartServlet" method="post">
                                        <input type="hidden" name="action" value="add">
                                        <input type="hidden" name="productId" value="${p.id}">
                                        <button type="submit" class="btn-add">Add to Cart</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</body>
</html>