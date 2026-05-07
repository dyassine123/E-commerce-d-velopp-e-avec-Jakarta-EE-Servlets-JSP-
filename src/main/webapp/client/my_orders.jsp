<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ========================================
           My Orders Page - Professional Styles
           ======================================== */

        /* ---------- CSS Variables ---------- */
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #34495e;
            --accent-color: #3498db;
            --accent-hover: #2980b9;
            --light-bg: #f8f9fa;
            --white: #ffffff;
            --dark-text: #2c3e50;
            --gray-text: #7f8c8d;
            --border-color: #e5e7eb;
            --shadow-sm: 0 2px 10px rgba(0,0,0,0.05);
            --shadow-md: 0 5px 20px rgba(0,0,0,0.08);
            --shadow-lg: 0 15px 30px rgba(0,0,0,0.15);
            --transition-fast: 0.2s ease;
            --transition-base: 0.3s ease;
            --border-radius: 12px;

            /* Status Colors */
            --pending-bg: #fef3c7;
            --pending-text: #d97706;
            --completed-bg: #d1fae5;
            --completed-text: #059669;
            --failed-bg: #fee2e2;
            --failed-text: #dc2626;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--light-bg);
            color: var(--dark-text);
            line-height: 1.5;
        }

        /* ---------- Container ---------- */
        .container {
            max-width: 1000px;
            margin: 80px auto 40px;
            padding: 0 20px;
            animation: fadeIn 0.5s ease-out;
        }

        /* ---------- Card ---------- */
        .card {
            background: var(--white);
            border-radius: var(--border-radius);
            box-shadow: var(--shadow-sm);
            overflow: hidden;
            transition: box-shadow var(--transition-base), transform var(--transition-base);
            border: 1px solid var(--border-color);
            animation: slideInUp 0.5s ease-out;
        }

        .card:hover {
            box-shadow: var(--shadow-md);
            transform: translateY(-4px);
        }

        .card-header {
            padding: 1.5rem 2rem;
            border-bottom: 1px solid var(--border-color);
            background: linear-gradient(135deg, var(--light-bg), #ffffff);
        }

        .card-header h2 {
            margin: 0;
            font-size: 1.6rem;
            color: var(--primary-color);
            font-weight: 600;
        }

        .card-body {
            padding: 0;
        }

        /* ---------- Table ---------- */
        .table-responsive {
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            min-width: 600px; /* Ensures table doesn't break on mobile */
        }

        th {
            background-color: var(--light-bg);
            padding: 1.2rem 1rem;
            font-size: 0.75rem;
            text-transform: uppercase;
            color: var(--gray-text);
            font-weight: 600;
            letter-spacing: 0.05em;
            border-bottom: 2px solid var(--border-color);
        }

        td {
            padding: 1.2rem 1rem;
            border-bottom: 1px solid var(--border-color);
            color: var(--dark-text);
            font-size: 0.95rem;
            transition: background-color var(--transition-fast);
        }

        tr:last-child td {
            border-bottom: none;
        }

        tbody tr {
            transition: background-color var(--transition-fast), transform var(--transition-fast);
            animation: fadeInRow 0.4s ease-out;
            animation-fill-mode: both;
        }

        /* Stagger row animations */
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

        tbody tr:hover {
            background-color: var(--light-bg);
            transform: scale(1.01);
            box-shadow: var(--shadow-sm);
        }

        td:first-child {
            font-weight: 600;
            color: var(--primary-color);
        }

        td:nth-child(3) {
            font-weight: 600;
            color: var(--accent-color);
        }

        /* ---------- Status Badges ---------- */
        .status-badge {
            padding: 6px 14px;
            border-radius: 30px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            display: inline-block;
            transition: transform var(--transition-fast), box-shadow var(--transition-fast);
        }

        .status-badge:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-sm);
        }

        .status-pending {
            background-color: var(--pending-bg);
            color: var(--pending-text);
        }

        .status-completed {
            background-color: var(--completed-bg);
            color: var(--completed-text);
        }

        .status-failed {
            background-color: var(--failed-bg);
            color: var(--failed-text);
        }

        /* ---------- Empty State ---------- */
        .empty-state {
            padding: 60px 20px;
            text-align: center;
            color: var(--gray-text);
            animation: fadeIn 0.6s ease-out;
        }

        .empty-state h3 {
            font-size: 1.8rem;
            color: var(--primary-color);
            margin-bottom: 10px;
        }

        .empty-state p {
            font-size: 1rem;
            margin-bottom: 20px;
        }

        .empty-state a {
            color: var(--accent-color);
            text-decoration: none;
            font-weight: 600;
            font-size: 1rem;
            transition: color var(--transition-fast);
            display: inline-block;
            position: relative;
        }

        .empty-state a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -4px;
            left: 0;
            background-color: var(--accent-color);
            transition: width var(--transition-base);
        }

        .empty-state a:hover {
            color: var(--accent-hover);
        }

        .empty-state a:hover::after {
            width: 100%;
        }

        /* ---------- Animations ---------- */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeInRow {
            from {
                opacity: 0;
                transform: translateX(-10px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        /* ---------- Responsive ---------- */
        @media (max-width: 768px) {
            .container {
                margin-top: 60px;
            }

            .card-header h2 {
                font-size: 1.4rem;
            }

            th, td {
                padding: 1rem 0.8rem;
                font-size: 0.85rem;
            }

            .status-badge {
                padding: 4px 10px;
                font-size: 0.7rem;
            }
        }

        @media (max-width: 480px) {
            .card-header {
                padding: 1rem 1.5rem;
            }

            .empty-state h3 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="/common/client/header.jsp" />

    <div class="container">
        <div class="card">
            <div class="card-header">
                <h2>Order History</h2>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${empty orderList}">
                        <div class="empty-state">
                            <h3>No orders yet</h3>
                            <p>Looks like you haven't made any purchases.</p>
                            <a href="${pageContext.request.contextPath}/client/home.jsp">Start Shopping</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>

                                        <th>Date</th>
                                        <th>Total</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${orderList}" var="order">
                                        <tr>

                                            <td>
                                                <fmt:formatDate value="${order.orderDate}" pattern="MMM dd, yyyy - hh:mm a" />
                                            </td>
                                            <td>$${order.totalAmount}</td>
                                            <td>
                                                <span class="status-badge ${order.status == 'Pending' || order.status == 'Order in progress' || order.status == 'in progress' ? 'status-pending' : (order.status == 'Failed' || order.status == 'Order failed' || order.status == 'Echec' ? 'status-failed' : 'status-completed')}">
                                                    ${order.status == 'Pending' ? 'Pending' : order.status == 'Completed' ? 'Completed' : order.status == 'Failed' ? 'Failed' : order.status}
                                                </span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</body>
</html>