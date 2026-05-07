<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<!-- Add CSS Link here so all pages have it automatically -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

<style>
/* ========================================
   Modern E-Commerce Header Styles
   ======================================== */

/* Header Container */
header {
    background-color: var(--white, #ffffff);
    box-shadow: var(--shadow-sm, 0 2px 10px rgba(0,0,0,0.05));
    position: sticky;
    top: 0;
    z-index: 1000;
    padding: 0 5%;
    height: 80px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    transition: box-shadow var(--transition-base, 0.3s ease);
}

header:hover {
    box-shadow: var(--shadow-md, 0 5px 20px rgba(0,0,0,0.08));
}

/* Logo */
.logo {
    font-size: 1.8rem;
    font-weight: 700;
    color: var(--primary-color, #2c3e50);
    letter-spacing: -0.5px;
    transition: color var(--transition-fast, 0.2s ease);
}

.logo:hover {
    color: var(--accent-color, #3498db);
}

/* Navigation */
header nav {
    display: flex;
    gap: 2rem;
    align-items: center;
}

header nav a {
    text-decoration: none;
    color: var(--dark-text, #2c3e50);
    font-weight: 500;
    font-size: 1rem;
    transition: color var(--transition-fast, 0.2s ease);
    position: relative;
    padding: 0.5rem 0;
}

/* Underline animation */
header nav a::after {
    content: '';
    position: absolute;
    width: 0;
    height: 2px;
    bottom: 0;
    left: 0;
    background-color: var(--accent-color, #3498db);
    transition: width var(--transition-base, 0.3s ease);
}

header nav a:hover {
    color: var(--accent-color, #3498db);
}

header nav a:hover::after {
    width: 100%;
}

/* Active link */
header nav a.active {
    color: var(--accent-color, #3498db);
    font-weight: 600;
}

header nav a.active::after {
    width: 100%;
    background-color: var(--accent-color, #3498db);
}

/* Special styling for logout link */
header nav a[style*="color: #e74c3c"] {
    color: #e74c3c !important;
}

header nav a[style*="color: #e74c3c"]:hover {
    color: #c0392b !important;
}

header nav a[style*="color: #e74c3c"]::after {
    background-color: #e74c3c;
}

/* Responsive Design */
@media (max-width: 768px) {
    header {
        flex-direction: column;
        height: auto;
        padding: 15px 5%;
    }

    header nav {
        margin-top: 15px;
        gap: 1rem;
        flex-wrap: wrap;
        justify-content: center;
    }

    header nav a {
        font-size: 0.9rem;
        padding: 0.3rem 0;
    }

    .logo {
        font-size: 1.6rem;
    }
}

@media (max-width: 480px) {
    header nav {
        gap: 0.8rem;
    }

    header nav a {
        font-size: 0.85rem;
    }
}
</style>

<header>
    <div class="logo">E-Shop</div>
    <nav>
        <!-- 1. GUEST (Not Logged In) -->
        <c:if test="${empty sessionScope.user}">
            <a href="${pageContext.request.contextPath}/client/home.jsp">Shop</a>
            <a href="${pageContext.request.contextPath}/login.jsp" class="${fn:contains(pageContext.request.requestURI, 'login') ? 'active' : ''}">Login</a>
            <a href="${pageContext.request.contextPath}/signup.jsp" class="${fn:contains(pageContext.request.requestURI, 'signup') ? 'active' : ''}">Sign Up</a>
        </c:if>

        <!-- 2. ADMIN -->
        <c:if test="${not empty sessionScope.user && sessionScope.user.role == 'admin'}">
            <a href="${pageContext.request.contextPath}/admin/home.jsp">Dashboard</a>
            <a href="${pageContext.request.contextPath}/admin/list_categories.jsp">Manage Categories</a>
            <a href="${pageContext.request.contextPath}/admin/list_products.jsp">Manage Products</a>
            <!-- UPDATED: Added Orders and Profile links -->
            <a href="${pageContext.request.contextPath}/AdminOrdersServlet">Orders</a>
            <a href="${pageContext.request.contextPath}/admin/profile.jsp">Profile</a>
            <!-- --- -->
            <a href="${pageContext.request.contextPath}/logout.jsp">Logout</a>
        </c:if>

        <!-- 3. CLIENT -->
        <c:if test="${not empty sessionScope.user && sessionScope.user.role == 'client'}">
            <a href="${pageContext.request.contextPath}/client/home.jsp">Shop</a>
            <a href="${pageContext.request.contextPath}/CartServlet">My Cart</a>
            <a href="${pageContext.request.contextPath}/OrderHistoryServlet">My Orders</a>
            <a href="${pageContext.request.contextPath}/client/profile.jsp">My Profile</a>
            <a href="${pageContext.request.contextPath}/logout.jsp" style="color: #e74c3c;">Logout</a>
        </c:if>
    </nav>
</header>