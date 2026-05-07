<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - All Orders</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --breeze-gray-100: #f3f4f6;
            --breeze-gray-800: #1f2937;
            --breeze-indigo: #4f46e5;
            --breeze-green: #10b981;
            --breeze-yellow: #f59e0b;
        }
        body { background-color: var(--breeze-gray-100); font-family: 'Inter', sans-serif; color: var(--breeze-gray-800); margin: 0; padding: 0; }
        .container { max-width: 1200px; margin: 80px auto 20px auto; padding: 0 20px; }

        .card { background: white; border-radius: 0.75rem; box-shadow: 0 1px 3px rgba(0,0,0,0.1); overflow: hidden; }
        .card-header { padding: 1.5rem; border-bottom: 1px solid #e5e7eb; display: flex; justify-content: space-between; align-items: center; }
        h2 { margin: 0; font-size: 1.25rem; color: #111827; }

        table { width: 100%; border-collapse: collapse; text-align: left; }
        th { background-color: #f9fafb; padding: 1rem; font-size: 0.75rem; text-transform: uppercase; color: #6b7280; font-weight: 600; letter-spacing: 0.05em; text-align: left; }
        td { padding: 1rem; border-bottom: 1px solid #e5e7eb; color: #374151; font-size: 0.9rem; }
        tr:last-child td { border-bottom: none; }

        .status-badge { padding: 4px 12px; border-radius: 9999px; font-size: 0.75rem; font-weight: 600; text-transform: uppercase; display: inline-block; }
        .status-Pending { background-color: #fef3c7; color: #d97706; }
        .status-Completed { background-color: #d1fae5; color: #059669; }

        .empty-state { padding: 40px; text-align: center; color: #6b7280; }
        @media (max-width: 768px) { table, thead, tbody, th, td, tr { display: block; } td { border: none; border-bottom: 1px solid #eee; } }
    </style>
</head>
<body>
    <jsp:include page="/common/client/header.jsp" />

    <div class="container">
        <div class="card">
            <div class="card-header">
                <h2>All Orders</h2>
            </div>
            <div style="overflow-x: auto;">
                <c:choose>
                    <c:when test="${empty orderList}">
                        <div class="empty-state">No orders found.</div>
                    </c:when>
                    <c:otherwise>
                        <table>
                            <thead>
                                <tr>
                                    <th>Order ID</th>
                                    <th>Client</th>
                                    <th>Date</th>
                                    <th>Total</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                                                        <tbody>
                                                            <c:forEach items="${orderList}" var="order">
                                                                <tr>
                                                                    <td>#${order.id}</td>
                                                                    <td><strong>${order.username}</strong></td>
                                                                    <td>
                                                                        <fmt:formatDate value="${order.orderDate}" pattern="MMM dd, yyyy - hh:mm a" />
                                                                    </td>
                                                                    <td style="font-weight: 600;">$${order.totalAmount}</td>
                                                                    <td>
                                                                        <!-- STATUS DROPDOWN FORM -->
                                                                        <form action="${pageContext.request.contextPath}/AdminOrdersServlet" method="post">
                                                                            <input type="hidden" name="action" value="updateStatus">
                                                                            <input type="hidden" name="orderId" value="${order.id}">

                                                                            <select name="status" onchange="this.form.submit()"
                                                                                    style="padding: 5px; border-radius: 4px; border: 1px solid #ccc; cursor: pointer;">

                                                                                <!-- Selected if status is En Cours -->
                                                                                <option value="Pending" ${order.status == 'Pending' || order.status == 'Order in progress' || order.status == 'in progress' ? 'selected' : ''} style="color: #d97706;">
                                                                                    Order in progress
                                                                                </option>

                                                                                <!-- Selected if status is Succes -->
                                                                                <option value="Completed" ${order.status == 'Completed' || order.status == 'Order successful' || order.status == 'Succes' ? 'selected' : ''} style="color: #059669;">
                                                                                    Order successful
                                                                                </option>

                                                                                <!-- Selected if status is Echec -->
                                                                                <option value="Failed" ${order.status == 'Failed' || order.status == 'Order failed' || order.status == 'Echec' ? 'selected' : ''} style="color: #dc2626;">
                                                                                    Order failed
                                                                                </option>
                                                                            </select>
                                                                        </form>
                                                                    </td>
                                                                </tr>
                                                            </c:forEach>
                                                        </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</body>
</html>