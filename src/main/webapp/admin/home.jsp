<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.ecommerce.dao.ProductDAO" %>
<%@ page import="com.ecommerce.dao.OrderDAO" %>
<%@ page import="com.ecommerce.model.Product" %>
<%@ page import="java.util.List" %>

<%
    ProductDAO productDAO = new ProductDAO();
    OrderDAO orderDAO = new OrderDAO();
    
    int productCount = productDAO.getAllProducts().size();
    int totalOrders = orderDAO.countAllOrders();
    int userCount = 1; // You can add a countAllUsers() to UserDAO later if needed
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ========================================
           Admin Dashboard - Professional & Animated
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
            min-height: 100vh;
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

        /* Header inside main (welcome) */
        main h2 {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.5rem;
        }

        main > p {
            color: var(--text-light);
            margin-bottom: 2rem;
            font-size: 1rem;
        }

        /* ---------- Dashboard Grid ---------- */
        .dashboard-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 1.5rem;
            margin-top: 1rem;
        }

        /* ---------- Stat Card ---------- */
        .stat-card {
            background: var(--white);
            padding: 1.5rem;
            border-radius: 1rem;
            box-shadow: var(--shadow-sm);
            border-left: 5px solid var(--primary);
            transition: var(--transition);
            animation: cardFadeUp 0.5s ease-out forwards;
            opacity: 0;
            transform: translateY(20px);
        }

        .stat-card:nth-child(1) { animation-delay: 0.1s; }
        .stat-card:nth-child(2) { animation-delay: 0.2s; }
        .stat-card:nth-child(3) { animation-delay: 0.3s; }
        .stat-card:nth-child(4) { animation-delay: 0.4s; }

        @keyframes cardFadeUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-lg);
            border-left-width: 8px;
        }

        .stat-card h3 {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary);
            margin: 0;
            line-height: 1.2;
        }

        .stat-card p {
            color: var(--text-light);
            font-size: 0.9rem;
            margin: 0.5rem 0 0 0;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Accent border for specific cards */
        .stat-card:nth-child(2) {
            border-left-color: var(--accent);
        }
        .stat-card:nth-child(4) {
            border-left-color: #10b981; /* green */
        }

        /* ---------- Action Card ---------- */
        .action-card {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: white;
            padding: 1.5rem;
            border-radius: 1rem;
            text-decoration: none;
            transition: var(--transition);
            box-shadow: var(--shadow-md);
            display: flex;
            flex-direction: column;
            justify-content: center;
            animation: cardFadeUp 0.5s 0.3s forwards;
            opacity: 0;
            transform: translateY(20px);
            border: none;
            position: relative;
            overflow: hidden;
        }

        .action-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.6s;
        }

        .action-card:hover::before {
            left: 100%;
        }

        .action-card:hover {
            transform: translateY(-5px) scale(1.02);
            box-shadow: var(--shadow-lg);
            background: linear-gradient(135deg, var(--accent), var(--accent-hover));
        }

        .action-card h3 {
            margin: 0 0 0.5rem 0;
            font-size: 1.25rem;
            font-weight: 600;
        }

        .action-card p {
            font-size: 0.85rem;
            opacity: 0.9;
            margin: 0;
        }

        /* Responsive */
        @media (max-width: 768px) {
            main {
                padding: 1rem;
            }
            main h2 {
                font-size: 1.6rem;
            }
            .dashboard-container {
                gap: 1rem;
            }
            .stat-card h3 {
                font-size: 2rem;
            }
        }

        @media (max-width: 480px) {
            main h2 {
                font-size: 1.4rem;
            }
        }
    </style>
</head>
<body>

    <jsp:include page="/common/client/header.jsp" />

    <main>
        <h2>Dashboard Overview</h2>
        <p>Welcome back, Admin. Here is your store overview.</p>

        <div class="dashboard-container">
            <!-- Statistic 1: Products -->
            <div class="stat-card">
                <h3><%= productCount %></h3>
                <p>Total Products</p>
            </div>

            <!-- Statistic 2: Users (Placeholder) -->
            <div class="stat-card">
                <h3><%= userCount %></h3>
                <p>Total Users</p>
            </div>

            <!-- Action Link: Manage Products -->
            <a href="${pageContext.request.contextPath}/admin/list_products.jsp" class="action-card">
                <h3>Manage Products</h3>
                <p>View list, Add, Edit, or Delete</p>
            </a>

            <!-- Total Orders -->
           <div class="stat-card">
               <h3><%= totalOrders %></h3>
               <p>Total Orders</p>
           </div>
        </div>
    </main>

</body>
</html>