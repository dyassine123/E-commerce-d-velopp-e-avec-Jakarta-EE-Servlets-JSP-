<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ========================================
           Checkout Page - Professional Styles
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

        /* ---------- Checkout Container ---------- */
        .checkout-container {
            max-width: 1200px;
            margin: 80px auto 20px;
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 30px;
            padding: 0 20px;
            animation: fadeIn 0.5s ease-out;
        }

        /* ---------- Cards ---------- */
        .card {
            background: var(--white);
            padding: 2rem;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow-sm);
            transition: box-shadow var(--transition-base), transform var(--transition-base);
            border: 1px solid var(--border-color);
            animation: slideInUp 0.5s ease-out;
            animation-fill-mode: both;
        }

        .card:hover {
            box-shadow: var(--shadow-md);
            transform: translateY(-4px);
        }

        /* Stagger animations */
        .card:first-child {
            animation-delay: 0.1s;
        }
        .card:nth-child(2) {
            animation-delay: 0.2s;
        }
        .card:last-child {
            animation-delay: 0.3s;
        }

        /* ---------- Typography ---------- */
        h2 {
            margin-top: 0;
            font-size: 1.5rem;
            color: var(--primary-color);
            font-weight: 600;
        }

        h3 {
            font-size: 1.2rem;
            color: var(--dark-text);
            border-bottom: 2px solid var(--accent-color);
            padding-bottom: 10px;
            margin-top: 0;
            margin-bottom: 20px;
            display: inline-block;
        }

        /* ---------- Order Summary Items ---------- */
        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            color: var(--gray-text);
            font-size: 0.95rem;
            padding: 5px 0;
            border-bottom: 1px dashed var(--border-color);
        }

        .summary-item span:first-child {
            font-weight: 500;
            color: var(--dark-text);
        }

        .summary-item span:last-child {
            font-weight: 600;
            color: var(--primary-color);
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 2px solid var(--border-color);
            font-weight: 700;
            font-size: 1.3rem;
            color: var(--primary-color);
        }

        .total-row span:last-child {
            color: var(--accent-color);
        }

        /* ---------- Billing Info ---------- */
        .billing-info p {
            margin-bottom: 8px;
            color: var(--dark-text);
        }

        .billing-info p strong {
            color: var(--primary-color);
        }

        .billing-info .member-badge {
            display: inline-block;
            background: #e0f7fa;
            color: #006064;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            margin-top: 5px;
        }

        /* ---------- Payment Method ---------- */
        .payment-box {
            background: var(--light-bg);
            padding: 1.5rem;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            transition: border-color var(--transition-fast), box-shadow var(--transition-fast);
        }

        .payment-box:hover {
            border-color: var(--accent-color);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }

        .payment-label {
            display: flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            font-weight: 500;
            color: var(--dark-text);
        }

        .payment-label input[type="radio"] {
            width: 18px;
            height: 18px;
            accent-color: var(--accent-color);
            cursor: pointer;
        }

        .payment-note {
            font-size: 0.8rem;
            color: var(--gray-text);
            margin-top: 8px;
            margin-left: 28px;
        }

        /* ---------- Place Order Button ---------- */
        .btn-place-order {
            width: 100%;
            background: var(--accent-color);
            color: white;
            padding: 15px;
            border: none;
            border-radius: 30px;
            font-size: 1rem;
            font-weight: 700;
            cursor: pointer;
            margin-top: 20px;
            transition: background-color var(--transition-fast), transform var(--transition-fast), box-shadow var(--transition-fast);
            box-shadow: 0 4px 10px rgba(52, 152, 219, 0.3);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .btn-place-order:hover {
            background: var(--accent-hover);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(52, 152, 219, 0.4);
        }

        .btn-place-order:active {
            transform: translateY(0);
            box-shadow: 0 2px 5px rgba(52, 152, 219, 0.3);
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

        /* ---------- Responsive ---------- */
        @media (max-width: 768px) {
            .checkout-container {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .card {
                padding: 1.5rem;
            }

            h3 {
                font-size: 1.1rem;
            }

            .total-row {
                font-size: 1.1rem;
            }
        }

        @media (max-width: 480px) {
            .checkout-container {
                margin-top: 60px;
            }

            .card {
                padding: 1rem;
            }

            .btn-place-order {
                padding: 12px;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="/common/client/header.jsp" />

    <form action="${pageContext.request.contextPath}/CheckoutServlet" method="post">
        <div class="checkout-container">

            <!-- LEFT: Order Summary -->
            <div class="card">
                <h3>Order Summary</h3>
                <c:forEach items="${cartItems}" var="item">
                    <div class="summary-item">
                        <span>${item.quantity}x ${item.product.name}</span>
                        <span>$${item.totalPrice}</span>
                    </div>
                </c:forEach>

                <div class="total-row">
                    <span>Total to Pay</span>
                    <span>$${grandTotal}</span>
                </div>
            </div>

            <!-- RIGHT: Billing & Payment -->
            <div>
                <div class="card" style="margin-bottom: 20px;">
                    <h3>Billing Address</h3>
                    <div class="billing-info">
                        <p><strong>${sessionScope.user.username}</strong></p>
                        <p>${sessionScope.user.email}</p>
                        <span class="member-badge">Client Member</span>
                    </div>
                </div>

                <div class="card">
                    <h3>Payment Method</h3>
                    <div class="payment-box">
                        <label class="payment-label">
                            <input type="radio" name="payment" checked> Cash on Delivery
                        </label>
                        <div class="payment-note">Pay with cash upon delivery.</div>
                    </div>

                    <button type="submit" class="btn-place-order">Place Order</button>
                </div>
            </div>

        </div>
    </form>
</body>
</html>