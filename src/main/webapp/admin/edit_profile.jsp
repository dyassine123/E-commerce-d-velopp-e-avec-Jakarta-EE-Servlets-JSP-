<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Admin Profile</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* ========================================
           Edit Admin Profile - Professional & Animated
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

        /* ---------- Header (assumed from include, but we ensure consistency) ---------- */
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

        /* ---------- Container ---------- */
        .container {
            max-width: 768px;
            margin: 2rem auto;
            padding: 0 1rem;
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
            border: 1px solid var(--border);
            overflow: hidden;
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

        /* Profile Header */
        .profile-header {
            padding: 2rem;
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            gap: 1.5rem;
            background: linear-gradient(135deg, var(--bg), var(--white));
        }

        .avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid var(--accent);
            padding: 3px;
            background: var(--white);
            transition: transform var(--transition);
        }

        .avatar:hover {
            transform: scale(1.1);
        }

        .header-info h2 {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 0.25rem;
        }

        .header-info p {
            color: var(--text-light);
            font-size: 0.95rem;
        }

        /* Body */
        .breeze-body {
            padding: 2rem;
        }

        /* Section Title */
        .section-title {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--primary);
            margin-bottom: 1.5rem;
            border-bottom: 2px solid var(--accent);
            padding-bottom: 0.5rem;
            display: inline-block;
        }

        /* Form Grid */
        .breeze-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
        }

        @media (max-width: 640px) {
            .breeze-grid {
                grid-template-columns: 1fr;
                gap: 1rem;
            }
        }

        /* Form Groups */
        .form-group-breeze {
            animation: slideUpFade 0.4s ease-out forwards;
            opacity: 0;
        }

        .form-group-breeze:nth-child(1) { animation-delay: 0.1s; }
        .form-group-breeze:nth-child(2) { animation-delay: 0.15s; }

        @keyframes slideUpFade {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        label {
            display: block;
            font-size: 0.9rem;
            font-weight: 600;
            color: var(--text);
            margin-bottom: 0.5rem;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 2px solid var(--border);
            border-radius: 0.75rem;
            font-size: 0.95rem;
            color: var(--text);
            background: var(--white);
            transition: var(--transition);
        }

        input:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.2);
            transform: scale(1.02);
        }

        input:hover {
            border-color: var(--accent-hover);
        }

        /* Action Row */
        .action-row {
            display: flex;
            justify-content: flex-end;
            gap: 1rem;
            margin-top: 2rem;
            flex-wrap: wrap;
        }

        /* Buttons */
        .btn-breeze {
            padding: 0.7rem 1.5rem;
            border-radius: 2rem;
            font-weight: 600;
            font-size: 0.9rem;
            cursor: pointer;
            border: none;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            box-shadow: var(--shadow-sm);
        }

        .btn-primary {
            background: var(--accent);
            color: white;
            box-shadow: 0 4px 10px rgba(59, 130, 246, 0.3);
        }

        .btn-primary:hover {
            background: var(--accent-hover);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(59, 130, 246, 0.4);
        }

        .btn-cancel {
            background: transparent;
            color: var(--text-light);
            border: 1px solid var(--border);
        }

        .btn-cancel:hover {
            background: var(--bg);
            color: var(--text);
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }

        /* Toggle Button (Change Password) */
        #showPasswordView {
            background: transparent;
            color: var(--accent);
            border: 1px solid var(--accent);
            margin-top: 1rem;
        }

        #showPasswordView:hover {
            background: var(--accent);
            color: white;
        }

        /* Alert */
        .alert-error {
            background: #fee2e2;
            color: #b91c1c;
            padding: 1rem;
            border-radius: 0.75rem;
            margin-bottom: 1.5rem;
            font-size: 0.9rem;
            border-left: 4px solid #ef4444;
            animation: shake 0.5s ease-out;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20% { transform: translateX(-8px); }
            40% { transform: translateX(8px); }
            60% { transform: translateX(-4px); }
            80% { transform: translateX(4px); }
        }

        /* View Toggle */
        .view {
            transition: opacity 0.3s ease, transform 0.3s ease;
        }
        .view-hidden {
            display: none;
            opacity: 0;
            transform: translateX(-20px);
        }
        .view-visible {
            display: block;
            opacity: 1;
            transform: translateX(0);
        }

        /* Responsive */
        @media (max-width: 480px) {
            .profile-header {
                flex-direction: column;
                text-align: center;
            }
            .breeze-body {
                padding: 1.5rem;
            }
            .action-row {
                justify-content: center;
            }
            .btn-breeze {
                width: 100%;
            }
        }
    </style>
</head>
<body>

    <jsp:include page="/common/client/header.jsp" />

    <div class="container">
        <div class="card">
            <div class="profile-header">
                <img src="https://ui-avatars.com/api/?name=${sessionScope.user.username}&background=3b82f6&color=fff&size=128" alt="Avatar" class="avatar">
                <div class="header-info">
                    <h2>${sessionScope.user.username}</h2>
                    <p>${sessionScope.user.email}</p>
                </div>
            </div>

            <div class="breeze-body">
                <% if(request.getParameter("error") != null) { %>
                    <div class="alert-error"><%= request.getParameter("error") %></div>
                <% } %>

                <!-- View 1: Profile Information -->
                <div id="viewProfile" class="view view-visible">
                    <form action="${pageContext.request.contextPath}/UserServlet" method="post">
                        <h3 class="section-title">Profile Information</h3>
                        <div class="breeze-grid">
                            <div class="form-group-breeze">
                                <label>Username</label>
                                <input type="text" name="username" value="${sessionScope.user.username}" required>
                            </div>
                            <div class="form-group-breeze">
                                <label>Email Address</label>
                                <input type="email" name="email" value="${sessionScope.user.email}" required>
                            </div>
                        </div>

                        <div class="action-row">
                            <a href="${pageContext.request.contextPath}/admin/profile.jsp" class="btn-breeze btn-cancel">Cancel</a>
                            <button type="submit" name="action" value="updateProfile" class="btn-breeze btn-primary">Update Profile</button>
                        </div>
                    </form>

                    <div style="text-align: right; margin-top: 20px;">
                        <button id="showPasswordView" class="btn-breeze">Change Password</button>
                    </div>
                </div>

                <!-- View 2: Change Password -->
                <div id="viewPassword" class="view view-hidden">
                    <form action="${pageContext.request.contextPath}/UserServlet" method="post">
                        <h3 class="section-title">Update Password</h3>
                        <div class="breeze-grid">
                            <div class="form-group-breeze">
                                <label>Current Password</label>
                                <input type="password" name="oldPassword" required>
                            </div>
                        </div>
                        <div class="breeze-grid" style="margin-top: 1rem;">
                            <div class="form-group-breeze">
                                <label>New Password</label>
                                <input type="password" name="newPassword" required>
                            </div>
                            <div class="form-group-breeze">
                                <label>Confirm Password</label>
                                <input type="password" name="confirmPassword" required>
                            </div>
                        </div>

                        <div class="action-row">
                            <button type="button" id="showProfileView" class="btn-breeze btn-cancel">Back to Profile</button>
                            <button type="submit" name="action" value="updatePassword" class="btn-breeze btn-primary">Update Password</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        const viewProfile = document.getElementById('viewProfile');
        const viewPassword = document.getElementById('viewPassword');
        const showPasswordBtn = document.getElementById('showPasswordView');
        const showProfileBtn = document.getElementById('showProfileView');

        function showView(show, hide) {
            show.classList.remove('view-hidden');
            show.classList.add('view-visible');
            hide.classList.remove('view-visible');
            hide.classList.add('view-hidden');
        }

        showPasswordBtn.addEventListener('click', function() {
            showView(viewPassword, viewProfile);
        });

        showProfileBtn.addEventListener('click', function() {
            showView(viewProfile, viewPassword);
        });
    </script>
</body>
</html>