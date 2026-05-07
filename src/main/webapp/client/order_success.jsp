<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Placed</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body { background-color: #f3f4f6; font-family: 'Inter', sans-serif; display: flex; justify-content: center; align-items: center; height: 80vh; }
        .success-card { background: white; padding: 40px; border-radius: 12px; text-align: center; box-shadow: 0 10px 25px rgba(0,0,0,0.1); max-width: 400px; }
        .icon { width: 80px; height: 80px; background: #d1fae5; color: #059669; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 20px; font-size: 40px; }
        h1 { margin: 0 0 10px; color: #1f2937; }
        p { color: #6b7280; margin-bottom: 30px; }
        .btn { background: #4f46e5; color: white; padding: 10px 20px; text-decoration: none; border-radius: 6px; font-weight: 500; }
    </style>
</head>
<body>
    <div class="success-card">
        <div class="icon">&#10004;</div>
        <h1>Order Placed!</h1>
        <p>Thank you for your purchase. Your order ID is #<%= request.getParameter("orderId") %>.</p>
        <a href="${pageContext.request.contextPath}/client/home.jsp" class="btn">Continue Shopping</a>
    </div>
</body>
</html>