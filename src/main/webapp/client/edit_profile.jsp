<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* ========================================
           Edit Profile Page - Professional Styles
           with Single-View Toggle (Profile or Password)
        ======================================== */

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

        /* Container & Card */
        .breeze-container {
            max-width: 768px;
            margin: 80px auto 40px;
            padding: 0 20px;
            animation: fadeIn 0.5s ease-out;
        }

        .breeze-card {
            background: var(--white);
            border: 1px solid var(--border-color);
            border-radius: var(--border-radius);
            box-shadow: var(--shadow-sm);
            overflow: hidden;
            transition: box-shadow var(--transition-base), transform var(--transition-base);
        }

        .breeze-card:hover {
            box-shadow: var(--shadow-md);
            transform: translateY(-4px);
        }

        /* Profile Header */
        .profile-header {
            padding: 2rem;
            border-bottom: 1px solid var(--border-color);
            display: flex;
            align-items: center;
            gap: 20px;
            background: linear-gradient(135deg, var(--light-bg), #ffffff);
        }

        .breeze-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid var(--accent-color);
            padding: 3px;
            background: var(--white);
            transition: transform var(--transition-base), border-color var(--transition-fast);
        }

        .breeze-avatar:hover {
            transform: scale(1.1);
            border-color: var(--accent-hover);
        }

        .header-info h2 {
            font-size: 1.5rem;
            color: var(--primary-color);
            margin-bottom: 5px;
            font-weight: 600;
        }

        .header-info p {
            color: var(--gray-text);
            font-size: 0.95rem;
        }

        /* Body */
        .breeze-body {
            padding: 2rem;
            min-height: 350px; /* To avoid layout shift when switching views */
        }

        /* Section Titles */
        .section-title {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--primary-color);
            margin-bottom: 1.5rem;
            border-bottom: 2px solid var(--accent-color);
            padding-bottom: 10px;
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
            animation: slideInUp 0.4s ease-out;
            animation-fill-mode: both;
        }

        .form-group-breeze:nth-child(1) { animation-delay: 0.05s; }
        .form-group-breeze:nth-child(2) { animation-delay: 0.1s; }
        .form-group-breeze:nth-child(3) { animation-delay: 0.15s; }
        .form-group-breeze:nth-child(4) { animation-delay: 0.2s; }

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

        label {
            display: block;
            font-size: 0.875rem;
            font-weight: 600;
            color: var(--dark-text);
            margin-bottom: 0.5rem;
            letter-spacing: 0.3px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-size: 0.95rem;
            color: var(--dark-text);
            background-color: var(--white);
            transition: border-color var(--transition-fast), box-shadow var(--transition-fast);
        }

        input:focus {
            outline: none;
            border-color: var(--accent-color);
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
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
            padding: 0.75rem 1.5rem;
            border-radius: 30px;
            font-weight: 600;
            font-size: 0.9rem;
            cursor: pointer;
            border: none;
            transition: background-color var(--transition-fast), transform var(--transition-fast), box-shadow var(--transition-fast);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }

        .btn-primary {
            background-color: var(--accent-color);
            color: white;
            box-shadow: 0 4px 10px rgba(52, 152, 219, 0.3);
        }

        .btn-primary:hover {
            background-color: var(--accent-hover);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(52, 152, 219, 0.4);
        }

        .btn-secondary {
            background-color: var(--light-bg);
            color: var(--dark-text);
            border: 1px solid var(--border-color);
        }

        .btn-secondary:hover {
            background-color: #e9ecef;
            transform: translateY(-2px);
            box-shadow: var(--shadow-sm);
        }

        .btn-cancel {
            background-color: white;
            border: 1px solid var(--border-color);
            color: var(--gray-text);
        }

        .btn-cancel:hover {
            background-color: var(--light-bg);
            color: var(--dark-text);
            transform: translateY(-2px);
            box-shadow: var(--shadow-sm);
        }

        .btn-primary:active,
        .btn-cancel:active {
            transform: translateY(0);
        }

        /* Alert Error */
        .alert-error {
            background-color: #fee2e2;
            color: #991b1b;
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 2rem;
            font-size: 0.9rem;
            border-left: 4px solid #e74c3c;
            animation: shake 0.5s ease-out;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20% { transform: translateX(-10px); }
            40% { transform: translateX(10px); }
            60% { transform: translateX(-5px); }
            80% { transform: translateX(5px); }
        }

        /* View Toggle Container */
        .view-container {
            position: relative;
            overflow: hidden;
        }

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

            .header-info h2 {
                font-size: 1.3rem;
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

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
    </style>
</head>
<body>
    <jsp:include page="/common/client/header.jsp" />

    <div class="breeze-container">
        <div class="breeze-card">
            <div class="profile-header">
                <img src="https://ui-avatars.com/api/?name=${sessionScope.user.username}&background=3498db&color=fff&size=128" alt="Avatar" class="breeze-avatar">
                <div class="header-info">
                    <h2>${sessionScope.user.username}</h2>
                    <p>${sessionScope.user.email}</p>
                </div>
            </div>

            <div class="breeze-body">
                <% if(request.getParameter("error") != null) { %>
                    <div class="alert-error"><%= request.getParameter("error") %></div>
                <% } %>

                <!-- View 1: Profile Information (visible by default) -->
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
                            <a href="${pageContext.request.contextPath}/client/profile.jsp" class="btn-breeze btn-cancel">Cancel</a>
                            <button type="submit" name="action" value="updateProfile" class="btn-breeze btn-primary">Update Profile</button>
                        </div>
                    </form>

                    <div style="text-align: right; margin-top: 20px;">
                        <button id="showPasswordView" class="btn-breeze btn-secondary">Change Password</button>
                    </div>
                </div>

                <!-- View 2: Change Password (hidden by default) -->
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

        // If there's a password error, automatically switch to password view
        const urlParams = new URLSearchParams(window.location.search);
        const errorParam = urlParams.get('error');
        if (errorParam && errorParam.toLowerCase().includes('password')) {
            showView(viewPassword, viewProfile);
        }
    </script>
</body>
</html>