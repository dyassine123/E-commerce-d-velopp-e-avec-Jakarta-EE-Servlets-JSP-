<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Cart</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
           /* ========================================
              Modern E-Commerce Professional Styles
              with Smooth Animations & Transitions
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
               --shadow-sm: 0 2px 10px rgba(0, 0, 0, 0.05);
               --shadow-md: 0 5px 20px rgba(0, 0, 0, 0.08);
               --shadow-lg: 0 15px 30px rgba(0, 0, 0, 0.15);
               --transition-fast: 0.2s ease;
               --transition-base: 0.3s ease;
               --transition-slow: 0.5s ease;
               --border-radius: 12px;
           }

           /* ---------- Base Reset ---------- */
           * {
               margin: 0;
               padding: 0;
               box-sizing: border-box;
           }

           body {
               font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
               background-color: var(--light-bg);
               color: var(--dark-text);
               line-height: 1.5;
           }

           /* ---------- Header Styles ---------- */
           .header {
               background-color: var(--white);
               box-shadow: var(--shadow-sm);
               position: sticky;
               top: 0;
               z-index: 1000;
               padding: 0 5%;
               height: 80px;
               display: flex;
               align-items: center;
               justify-content: space-between;
               transition: box-shadow var(--transition-base);
           }

           .header:hover {
               box-shadow: var(--shadow-md);
           }

           .logo a {
               font-size: 1.8rem;
               font-weight: 700;
               color: var(--primary-color);
               text-decoration: none;
               letter-spacing: -0.5px;
           }

           .logo a span {
               color: var(--accent-color);
           }

           .nav-links {
               display: flex;
               gap: 2rem;
               list-style: none;
           }

           .nav-links a {
               text-decoration: none;
               color: var(--dark-text);
               font-weight: 500;
               font-size: 1rem;
               transition: color var(--transition-fast);
               position: relative;
           }

           .nav-links a::after {
               content: '';
               position: absolute;
               width: 0;
               height: 2px;
               bottom: -4px;
               left: 0;
               background-color: var(--accent-color);
               transition: width var(--transition-base);
           }

           .nav-links a:hover {
               color: var(--accent-color);
           }

           .nav-links a:hover::after {
               width: 100%;
           }

           .header-icons {
               display: flex;
               gap: 1.5rem;
           }

           .header-icons a {
               color: var(--dark-text);
               font-size: 1.2rem;
               transition: color var(--transition-fast), transform var(--transition-fast);
           }

           .header-icons a:hover {
               color: var(--accent-color);
               transform: translateY(-2px);
           }
       /* ========================================
          Shopping Cart Page - Professional Styles
          with Smooth Animations & Interactions
          ======================================== */

       /* ---------- Cart Page Layout ---------- */
       main.cart-page {
           display: block;
           padding: 40px 20px;
           width: 100%;
           max-width: 1200px;
           margin: 80px auto 0 auto;
           animation: fadeIn 0.5s ease-out;
       }

       .cart-wrapper {
           display: flex;
           gap: 30px;
           align-items: flex-start;
           width: 100%;
       }

       /* ---------- Cart Header ---------- */
       .cart-header {
           margin-bottom: 20px;
           border-bottom: 2px solid rgba(0,0,0,0.05);
           padding-bottom: 15px;
       }

       .cart-header h2 {
           margin: 0;
           color: var(--dark-text, #2c3e50);
           font-size: 1.6rem;
           font-weight: 600;
       }

       /* ---------- Cart Items Section ---------- */
       .cart-list-section {
           flex: 3;
           display: flex;
           flex-direction: column;
           gap: 15px;
       }

       /* Cart Item Card */
       .cart-item {
           background: var(--white, #ffffff);
           border: 1px solid rgba(0,0,0,0.05);
           border-radius: var(--border-radius, 12px);
           padding: 20px;
           display: flex;
           align-items: center;
           justify-content: space-between;
           box-shadow: var(--shadow-sm, 0 1px 3px rgba(0,0,0,0.02));
           transition: all var(--transition-base, 0.3s ease);
           animation: slideIn 0.4s ease-out;
           animation-fill-mode: both;
       }

       /* Stagger animation for items */
       .cart-item:nth-child(odd) {
           animation-delay: 0.1s;
       }
       .cart-item:nth-child(even) {
           animation-delay: 0.2s;
       }

       @keyframes slideIn {
           from {
               opacity: 0;
               transform: translateX(-20px);
           }
           to {
               opacity: 1;
               transform: translateX(0);
           }
       }

       .cart-item:hover {
           box-shadow: var(--shadow-md, 0 4px 15px rgba(0,0,0,0.08));
           border-color: rgba(0,0,0,0.1);
           transform: translateY(-2px);
       }

       /* Item Left Section (image + text) */
       .item-left {
           display: flex;
           align-items: center;
           gap: 20px;
           flex: 1;
       }

       .item-img {
           width: 100px;
           height: 100px;
           object-fit: cover;
           border-radius: 8px;
           border: 1px solid rgba(0,0,0,0.05);
           transition: transform var(--transition-fast, 0.2s ease);
       }

       .cart-item:hover .item-img {
           transform: scale(1.05);
       }

       .item-text h4 {
           margin: 0 0 5px 0;
           font-size: 1.1rem;
           color: var(--dark-text, #2c3e50);
           font-weight: 600;
       }

       .item-text p {
           margin: 0;
           font-size: 0.9rem;
           color: var(--gray-text, #7f8c8d);
       }

       /* Item Right Section (price, quantity, delete) */
       .item-right {
           display: flex;
           align-items: center;
           gap: 40px;
       }

       .item-price {
           font-size: 1.2rem;
           font-weight: 700;
           color: var(--primary-color, #2c3e50);
           min-width: 80px;
           text-align: right;
       }

       /* Quantity Control */
       .qty-box {
           display: flex;
           align-items: center;
           border: 1px solid rgba(0,0,0,0.1);
           border-radius: 30px;
           overflow: hidden;
           background: var(--light-bg, #f8f9fa);
           transition: border-color var(--transition-fast, 0.2s ease);
       }

       .qty-box:hover {
           border-color: var(--accent-color, #3498db);
       }

       .qty-btn {
           background: transparent;
           border: none;
           padding: 8px 15px;
           cursor: pointer;
           font-weight: 700;
           font-size: 1rem;
           color: var(--dark-text, #2c3e50);
           text-decoration: none;
           transition: background-color var(--transition-fast, 0.2s ease), color var(--transition-fast, 0.2s ease);
       }

       .qty-btn:hover {
           background-color: var(--accent-color, #3498db);
           color: white;
       }

       .qty-val {
           width: 40px;
           text-align: center;
           font-weight: 600;
           font-size: 0.95rem;
           color: var(--dark-text, #2c3e50);
       }

       /* Remove Button */
       .btn-remove {
           background: none;
           border: none;
           color: rgba(0,0,0,0.2);
           font-size: 1.8rem;
           line-height: 1;
           cursor: pointer;
           transition: color var(--transition-fast, 0.2s ease), transform var(--transition-fast, 0.2s ease);
       }

       .btn-remove:hover {
           color: #e74c3c;
           transform: scale(1.1);
       }

       /* ---------- Cart Summary Box ---------- */
       .cart-summary-box {
           flex: 1;
           background: var(--white, #ffffff);
           border: 1px solid rgba(0,0,0,0.05);
           border-radius: var(--border-radius, 12px);
           padding: 25px;
           position: sticky;
           top: 100px;
           box-shadow: var(--shadow-sm, 0 2px 10px rgba(0,0,0,0.05));
           transition: box-shadow var(--transition-base, 0.3s ease);
           animation: fadeInUp 0.5s ease-out 0.2s both;
       }

       .cart-summary-box:hover {
           box-shadow: var(--shadow-md, 0 5px 20px rgba(0,0,0,0.08));
       }

       .summary-title {
           font-size: 1.3rem;
           margin-bottom: 20px;
           color: var(--dark-text, #2c3e50);
           border-bottom: 2px solid rgba(0,0,0,0.05);
           padding-bottom: 10px;
           font-weight: 600;
       }

       .summary-row {
           display: flex;
           justify-content: space-between;
           margin-bottom: 15px;
           color: var(--gray-text, #7f8c8d);
           font-size: 0.95rem;
       }

       .total-row {
           border-top: 2px solid rgba(0,0,0,0.05);
           margin-top: 15px;
           padding-top: 15px;
           display: flex;
           justify-content: space-between;
           align-items: center;
       }

       .total-price {
           font-size: 2rem;
           font-weight: 800;
           color: var(--primary-color, #2c3e50);
           letter-spacing: -0.5px;
       }

       /* Checkout Button */
       .btn-checkout {
           width: 100%;
           padding: 15px;
           margin-top: 20px;
           background: var(--primary-color, #2c3e50);
           color: white;
           border: none;
           border-radius: 30px;
           font-size: 1rem;
           font-weight: 700;
           cursor: pointer;
           text-transform: uppercase;
           letter-spacing: 0.5px;
           transition: background-color var(--transition-fast, 0.2s ease), transform var(--transition-fast, 0.2s ease), box-shadow var(--transition-fast, 0.2s ease);
           box-shadow: 0 4px 10px rgba(44, 62, 80, 0.3);
       }

       .btn-checkout:hover {
           background: var(--accent-color, #3498db);
           transform: translateY(-2px);
           box-shadow: 0 6px 15px rgba(52, 152, 219, 0.4);
       }

       .btn-checkout:active {
           transform: translateY(0);
           box-shadow: 0 2px 5px rgba(44, 62, 80, 0.3);
       }

       /* ---------- Empty Cart State ---------- */
       .empty-msg {
           text-align: center;
           padding: 80px 20px;
           background: var(--white, #ffffff);
           border-radius: var(--border-radius, 12px);
           box-shadow: var(--shadow-sm, 0 2px 10px rgba(0,0,0,0.05));
           animation: fadeIn 0.5s ease-out;
       }

       .empty-msg h3 {
           font-size: 2rem;
           color: var(--dark-text, #2c3e50);
           margin-bottom: 10px;
       }

       .empty-msg p {
           color: var(--gray-text, #7f8c8d);
           font-size: 1.1rem;
           margin-bottom: 20px;
       }

       .empty-msg .btn-checkout {
           width: auto;
           padding: 12px 40px;
           display: inline-block;
           text-decoration: none;
       }

       /* ---------- Responsive ---------- */
       @media (max-width: 992px) {
           .cart-wrapper {
               flex-direction: column;
           }

           .cart-summary-box {
               width: 100%;
               position: static;
           }
       }

       @media (max-width: 768px) {
           .cart-item {
               flex-direction: column;
               align-items: flex-start;
               gap: 15px;
           }

           .item-left {
               width: 100%;
           }

           .item-right {
               width: 100%;
               justify-content: space-between;
               gap: 15px;
               flex-wrap: wrap;
           }

           .item-price {
               text-align: left;
               min-width: auto;
           }

           .qty-box {
               order: 2;
           }

           .btn-remove {
               order: 3;
           }

           .cart-summary-box {
               padding: 20px;
           }

           .total-price {
               font-size: 1.6rem;
           }
       }

       @media (max-width: 480px) {
           .item-left {
               flex-direction: column;
               align-items: flex-start;
               gap: 10px;
           }

           .item-img {
               width: 80px;
               height: 80px;
           }

           .cart-header h2 {
               font-size: 1.3rem;
           }

           .summary-title {
               font-size: 1.1rem;
           }

           .btn-checkout {
               padding: 12px;
               font-size: 0.9rem;
           }
       }

       /* ---------- Animations ---------- */
       @keyframes fadeIn {
           from { opacity: 0; }
           to { opacity: 1; }
       }

       @keyframes fadeInUp {
           from {
               opacity: 0;
               transform: translateY(20px);
           }
           to {
               opacity: 1;
               transform: translateY(0);
           }
       }
    </style>
</head>
<body>
     <jsp:include page="/common/client/header.jsp" />

    <!-- Note the class 'cart-page' to override the global CSS -->
    <main class="cart-page">

        <c:choose>
            <c:when test="${empty cartItems}">
                <div class="empty-msg">
                    <h3>Your Cart is Empty</h3>
                    <p>Go add some cool products!</p>
                    <br>
                    <a href="${pageContext.request.contextPath}/client/home.jsp" class="btn-checkout" style="width: auto; padding: 10px 30px;">Go Shopping</a>
                </div>
            </c:when>

            <c:otherwise>
                <div class="cart-wrapper">

                    <!-- LEFT: Items List -->
                    <div class="cart-list-section">
                        <div class="cart-header">
                            <h2>Shopping Cart (${cartItems.size()})</h2>
                        </div>

                        <c:forEach items="${cartItems}" var="item">
                            <div class="cart-item">
                                <!-- Left: Image and Info -->
                                <div class="item-left">
                                    <img src="${pageContext.request.contextPath}/${item.product.imageUrl}" alt="Product" class="item-img">
                                    <div class="item-text">
                                        <h4>${item.product.name}</h4>
                                        <p>${item.product.description}</p>
                                        <p style="color: #999; font-size: 0.8rem;">${item.product.name}</p>
                                    </div>
                                </div>

                                <!-- Right: Controls -->
                                <div class="item-right">
                                    <!-- Price -->
                                    <div class="item-price">$${item.product.price}</div>

                                    <!-- Quantity -->
                                    <div class="qty-box">
                                        <a href="${pageContext.request.contextPath}/CartServlet?action=decrease&cartId=${item.cartId}" class="qty-btn">-</a>
                                        <div class="qty-val">${item.quantity}</div>
                                        <a href="${pageContext.request.contextPath}/CartServlet?action=increase&cartId=${item.cartId}" class="qty-btn">+</a>
                                    </div>

                                    <!-- Delete -->
                                    <a href="${pageContext.request.contextPath}/CartServlet?action=delete&cartId=${item.cartId}" class="btn-remove" title="Remove Item">&times;</a>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- RIGHT: Summary Box -->
                    <div class="cart-summary-box">
                        <div class="summary-title">Order Summary</div>

                        <div class="summary-row">
                            <span>Subtotal</span>
                            <span>$${grandTotal}</span>
                        </div>
                        <div class="summary-row">
                            <span>Shipping</span>
                            <span style="color: #27ae60;">Free</span>
                        </div>
                        <div class="summary-row">
                            <span>Tax</span>
                            <span>$0.00</span>
                        </div>

                        <div class="total-row">
                            <span>Total</span>
                            <span class="total-price">$${grandTotal}</span>
                        </div>

                        <form action="${pageContext.request.contextPath}/CheckoutServlet" method="get" style="margin-top: 20px;">
                            <button type="submit" class="btn-checkout">Proceed to Checkout</button>
                        </form>
                    </div>

                </div>
            </c:otherwise>
        </c:choose>

    </main>
</body>
</html>