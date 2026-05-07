<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Profile</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ========================================
           Admin Profile - Professional & Distinct
           ======================================== */

        :root {
            --primary-dark: #0f172a;
            --primary: #1e293b;
            --primary-light: #334155;
            --accent: #3b82f6;
            --accent-hover: #2563eb;
            --bg: #f1f5f9;
            --white: #ffffff;
            --text: #0f172a;
            --text-light: #475569;
            --border: #e2e8f0;
            --shadow-sm: 0 4px 6px -1px rgb(0 0 0 / 0.05);
            --shadow-md: 0 10px 15px -3px rgb(0 0 0 / 0.1);
            --shadow-lg: 0 20px 25px -5px rgb(0 0 0 / 0.1);
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            --gradient: linear-gradient(135deg, var(--primary), var(--primary-light));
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
        /* Assuming header from include is already styled, but we keep it consistent */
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

        /* ---------- Main ---------- */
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

        /* ---------- Profile Grid ---------- */
        .profile-grid {
            display: grid;
            grid-template-columns: 300px 1fr;
            gap: 2rem;
        }

        /* ---------- Profile Card (Left) ---------- */
        .profile-card {
            background: var(--white);
            border-radius: 1.5rem;
            padding: 2rem 1.5rem;
            text-align: center;
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border);
            transition: var(--transition);
            animation: slideInLeft 0.5s ease-out;
            position: relative;
            overflow: hidden;
        }

        .profile-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 8px;
            background: var(--gradient);
        }

        .profile-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-lg), 0 0 0 2px var(--accent);
        }

        @keyframes slideInLeft {
            from { opacity: 0; transform: translateX(-20px); }
            to { opacity: 1; transform: translateX(0); }
        }

        .avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid var(--accent);
            padding: 4px;
            background: var(--white);
            margin-bottom: 1rem;
            transition: transform var(--transition);
        }

        .avatar:hover {
            transform: scale(1.1);
        }

        .profile-name {
            font-size: 1.6rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.5rem;
        }

        .profile-role {
            background: linear-gradient(135deg, var(--accent), var(--accent-hover));
            color: white;
            padding: 0.3rem 1.2rem;
            border-radius: 2rem;
            font-size: 0.85rem;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 1.5rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 10px rgba(59, 130, 246, 0.3);
        }

        .admin-badge {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            margin-top: 1rem;
            font-size: 0.9rem;
            color: var(--text-light);
        }

        .admin-badge svg {
            width: 16px;
            height: 16px;
            fill: var(--accent);
        }

        /* Action Buttons */
        .btn-admin {
            display: block;
            width: 100%;
            padding: 0.8rem 1rem;
            margin-top: 1rem;
            background: var(--bg);
            color: var(--text);
            text-decoration: none;
            border-radius: 0.75rem;
            font-weight: 600;
            transition: var(--transition);
            border: 1px solid var(--border);
            text-align: center;
        }

        .btn-admin:hover {
            background: var(--accent);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(59, 130, 246, 0.3);
            border-color: var(--accent);
        }

        .btn-admin i {
            margin-right: 0.5rem;
        }

        /* ---------- Info Card (Right) ---------- */
        .info-card {
            background: var(--white);
            border-radius: 1.5rem;
            padding: 2rem;
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border);
            transition: var(--transition);
            animation: slideInRight 0.5s ease-out 0.1s both;
        }

        .info-card:hover {
            box-shadow: var(--shadow-lg), 0 0 0 2px var(--accent);
        }

        @keyframes slideInRight {
            from { opacity: 0; transform: translateX(20px); }
            to { opacity: 1; transform: translateX(0); }
        }

        .info-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 2rem;
        }

        .info-header h2 {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--primary);
            position: relative;
            padding-bottom: 0.5rem;
        }

        .info-header h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 4px;
            background: var(--gradient);
            border-radius: 2px;
        }

        .info-badge {
            background: var(--bg);
            color: var(--accent);
            padding: 0.3rem 1rem;
            border-radius: 2rem;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
        }

        .info-group {
            animation: fadeUp 0.4s ease-out forwards;
            opacity: 0;
        }

        .info-group:nth-child(1) { animation-delay: 0.2s; }
        .info-group:nth-child(2) { animation-delay: 0.25s; }
        .info-group:nth-child(3) { animation-delay: 0.3s; }
        .info-group:nth-child(4) { animation-delay: 0.35s; }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .info-label {
            font-size: 0.8rem;
            text-transform: uppercase;
            color: var(--text-light);
            letter-spacing: 0.5px;
            margin-bottom: 0.25rem;
        }

        .info-value {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--primary);
            word-break: break-word;
        }

        .info-value small {
            font-size: 0.9rem;
            font-weight: 400;
            color: var(--text-light);
        }

        .full-access {
            display: inline-block;
            background: #dcfce7;
            color: #166534;
            padding: 0.3rem 1rem;
            border-radius: 2rem;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .edit-btn {
            background: var(--gradient);
            color: white;
            border: none;
            padding: 0.8rem 2rem;
            border-radius: 2rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            margin-top: 2rem;
            width: auto;
            display: inline-block;
        }

        .edit-btn:hover {
            background: var(--accent-hover);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(59, 130, 246, 0.4);
        }

        /* ---------- Responsive ---------- */
        @media (max-width: 768px) {
            .profile-grid {
                grid-template-columns: 1fr;
            }
            .info-grid {
                grid-template-columns: 1fr;
            }
            main {
                padding: 1rem;
            }
        }
    </style>
</head>
<body>

    <jsp:include page="/common/client/header.jsp" />

    <main>
        <div class="profile-grid">

            <!-- Left Side: Profile Card (Admin) -->
            <div class="profile-card">
                <img src="https://ui-avatars.com/api/?name=${sessionScope.user.username}&background=3b82f6&color=fff&size=128" alt="Avatar" class="avatar">
                <h3 class="profile-name">${sessionScope.user.username}</h3>
                <span class="profile-role">${sessionScope.user.role}</span>

                <div class="admin-badge">
                    <svg viewBox="0 0 24 24" width="16" height="16">
                        <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                    </svg>
                    <span>Administrator</span>
                </div>

                <a href="${pageContext.request.contextPath}/admin/list_products.jsp" class="btn-admin">
                    <span>📦 Manage Products</span>
                </a>
                <a href="${pageContext.request.contextPath}/AdminOrdersServlet" class="btn-admin">
                    <span>📋 View All Orders</span>
                </a>
            </div>

            <!-- Right Side: Info Card -->
            <div class="info-card">
                <div class="info-header">
                    <h2>Admin Details</h2>
                    <span class="info-badge">Full Access</span>
                </div>

                <div class="info-grid">
                    <div class="info-group">
                        <div class="info-label">Username</div>
                        <div class="info-value">${sessionScope.user.username}</div>
                    </div>

                    <div class="info-group">
                        <div class="info-label">Email Address</div>
                        <div class="info-value">${sessionScope.user.email}</div>
                    </div>

                    <div class="info-group">
                        <div class="info-label">Account Role</div>
                        <div class="info-value" style="text-transform: capitalize;">${sessionScope.user.role}</div>
                    </div>

                    <div class="info-group">
                        <div class="info-label">Dashboard Access</div>
                        <div class="info-value">
                            <span class="full-access">Full Access</span>
                        </div>
                    </div>
                </div>

                <div style="text-align: right; margin-top: 2rem;">
                    <!-- NEW CODE -->
                <a href="${pageContext.request.contextPath}/admin/edit_profile.jsp" class="btn-breeze">
                    Edit Profile
                </a>
                </div>
            </div>

        </div>
    </main>

</body>
</html>