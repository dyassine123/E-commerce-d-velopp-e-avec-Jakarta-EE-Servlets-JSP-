<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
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
         Profile Page - Professional Styles
         with Smooth Animations & Interactions
         ======================================== */

      /* ---------- Profile Container ---------- */
      .profile-container {
          max-width: 1200px;
          margin: 80px auto 0;
          display: grid;
          grid-template-columns: 300px 1fr;
          gap: 30px;
          padding: 40px 20px;
          animation: fadeIn 0.5s ease-out;
      }

      /* ---------- Profile Card (Left) ---------- */
      .profile-card {
          background: var(--white, #ffffff);
          border-radius: var(--border-radius, 12px);
          padding: 30px;
          text-align: center;
          box-shadow: var(--shadow-sm, 0 5px 15px rgba(0,0,0,0.05));
          height: fit-content;
          transition: box-shadow var(--transition-base, 0.3s ease), transform var(--transition-base, 0.3s ease);
          animation: slideInLeft 0.5s ease-out;
      }

      .profile-card:hover {
          box-shadow: var(--shadow-md, 0 8px 25px rgba(0,0,0,0.1));
          transform: translateY(-4px);
      }

      /* Avatar */
      .avatar {
          width: 120px;
          height: 120px;
          border-radius: 50%;
          margin: 0 auto 20px;
          border: 4px solid var(--accent-color, #3498db);
          padding: 4px;
          background: white;
          transition: transform var(--transition-base, 0.3s ease), border-color var(--transition-fast, 0.2s ease);
      }

      .profile-card:hover .avatar {
          transform: scale(1.05);
          border-color: var(--accent-hover, #2980b9);
      }

      .profile-name {
          font-size: 1.6rem;
          color: var(--primary-color, #2c3e50);
          margin-bottom: 8px;
          font-weight: 700;
          line-height: 1.3;
      }

      .profile-role {
          background: linear-gradient(135deg, #e0f7fa, #b2ebf2);
          color: #006064;
          padding: 6px 20px;
          border-radius: 30px;
          font-size: 0.85rem;
          font-weight: 600;
          display: inline-block;
          margin-bottom: 25px;
          text-transform: uppercase;
          letter-spacing: 0.5px;
      }

      /* Action Buttons */
      .btn-action {
          display: block;
          width: 100%;
          padding: 12px 15px;
          margin-top: 12px;
          background: var(--light-bg, #f8f9fa);
          color: var(--dark-text, #2c3e50);
          text-decoration: none;
          border-radius: 30px;
          font-weight: 600;
          font-size: 0.95rem;
          transition: all var(--transition-fast, 0.2s ease);
          border: 1px solid rgba(0,0,0,0.05);
          box-shadow: 0 2px 5px rgba(0,0,0,0.02);
      }

      .btn-action:hover {
          background: var(--accent-color, #3498db);
          color: white;
          transform: translateY(-2px);
          box-shadow: 0 4px 10px rgba(52, 152, 219, 0.3);
          border-color: var(--accent-color, #3498db);
      }

      .btn-action:first-of-type {
          margin-top: 0;
      }

      /* ---------- Info Card (Right) ---------- */
      .info-card {
          background: var(--white, #ffffff);
          border-radius: var(--border-radius, 12px);
          padding: 40px;
          box-shadow: var(--shadow-sm, 0 5px 15px rgba(0,0,0,0.05));
          transition: box-shadow var(--transition-base, 0.3s ease), transform var(--transition-base, 0.3s ease);
          animation: slideInRight 0.5s ease-out 0.1s both;
      }

      .info-card:hover {
          box-shadow: var(--shadow-md, 0 8px 25px rgba(0,0,0,0.1));
          transform: translateY(-4px);
      }

      .info-card h2 {
          font-size: 1.8rem;
          color: var(--primary-color, #2c3e50);
          margin-bottom: 30px;
          border-bottom: 3px solid var(--accent-color, #3498db);
          padding-bottom: 10px;
          display: inline-block;
          font-weight: 600;
      }

      /* Info Groups */
      .info-group {
          margin-bottom: 25px;
          border-bottom: 1px solid rgba(0,0,0,0.05);
          padding-bottom: 20px;
          transition: transform var(--transition-fast, 0.2s ease);
      }

      .info-group:hover {
          transform: translateX(5px);
      }

      .info-group:last-child {
          border-bottom: none;
      }

      .info-label {
          font-size: 0.85rem;
          text-transform: uppercase;
          color: var(--gray-text, #7f8c8d);
          letter-spacing: 1px;
          margin-bottom: 6px;
          font-weight: 500;
      }

      .info-value {
          font-size: 1.3rem;
          color: var(--dark-text, #2c3e50);
          font-weight: 600;
          line-height: 1.4;
      }

      /* Edit Button (replaces old .btn) */
      .info-card .btn {
          display: inline-block;
          padding: 12px 30px;
          margin-top: 20px;
          background: var(--primary-color, #2c3e50);
          color: white;
          border: none;
          border-radius: 30px;
          font-size: 1rem;
          font-weight: 600;
          cursor: pointer;
          text-decoration: none;
          text-align: center;
          transition: background-color var(--transition-fast, 0.2s ease), transform var(--transition-fast, 0.2s ease), box-shadow var(--transition-fast, 0.2s ease);
          box-shadow: 0 4px 10px rgba(44, 62, 80, 0.3);
          width: auto;
          min-width: 200px;
      }

      .info-card .btn:hover {
          background: var(--accent-color, #3498db);
          transform: translateY(-2px);
          box-shadow: 0 6px 15px rgba(52, 152, 219, 0.4);
      }

      .info-card .btn:active {
          transform: translateY(0);
          box-shadow: 0 2px 5px rgba(44, 62, 80, 0.3);
      }

      /* ---------- Animations ---------- */
      @keyframes fadeIn {
          from { opacity: 0; }
          to { opacity: 1; }
      }

      @keyframes slideInLeft {
          from {
              opacity: 0;
              transform: translateX(-30px);
          }
          to {
              opacity: 1;
              transform: translateX(0);
          }
      }

      @keyframes slideInRight {
          from {
              opacity: 0;
              transform: translateX(30px);
          }
          to {
              opacity: 1;
              transform: translateX(0);
          }
      }

      /* ---------- Responsive ---------- */
      @media (max-width: 992px) {
          .profile-container {
              grid-template-columns: 1fr 2fr;
              gap: 20px;
          }
      }

      @media (max-width: 768px) {
          .profile-container {
              grid-template-columns: 1fr;
              margin-top: 60px;
              padding: 20px;
          }

          .profile-card {
              max-width: 400px;
              margin: 0 auto;
              width: 100%;
          }

          .info-card {
              max-width: 600px;
              margin: 0 auto;
              width: 100%;
          }

          .info-card h2 {
              font-size: 1.6rem;
          }

          .info-value {
              font-size: 1.1rem;
          }
      }

      @media (max-width: 480px) {
          .profile-name {
              font-size: 1.3rem;
          }

          .avatar {
              width: 100px;
              height: 100px;
          }

          .info-card {
              padding: 25px;
          }

          .info-card .btn {
              width: 100%;
          }
      }
    </style>
</head>
<body>

<jsp:include page="/common/client/header.jsp" />

    <main>
        <div class="profile-container">

            <!-- Left Side: Avatar & Quick Links -->
            <div class="profile-card">
                <!-- Dynamic Avatar using UI Avatars API -->
                <img src="https://ui-avatars.com/api/?name=${sessionScope.user.username}&background=3498db&color=fff&size=128"
                     alt="Avatar" class="avatar">

                <h3 class="profile-name">${sessionScope.user.username}</h3>
                <span class="profile-role">${sessionScope.user.role}</span>

                <a href="${pageContext.request.contextPath}/client/home.jsp" class="btn-action">Browse Products</a>
                <a href="${pageContext.request.contextPath}/OrderHistoryServlet" class="btn-action">View Orders</a>
            </div>

            <!-- Right Side: Detailed Info -->
            <div class="info-card">
                <h2 style="margin-bottom: 30px; border-bottom: 2px solid var(--accent-color); padding-bottom: 10px; display:inline-block;">
                    Account Details
                </h2>

                <div class="info-group">
                    <div class="info-label">Username</div>
                    <div class="info-value">${sessionScope.user.username}</div>
                </div>



                <div class="info-group">
                    <div class="info-label">Account Role</div>
                    <div class="info-value" style="text-transform: capitalize;">${sessionScope.user.role}</div>
                </div>

                <div class="info-group">
                    <div class="info-label">Member Since</div>
                    <div class="info-value">Today</div> <!-- You can add a 'created_at' column later -->
                </div>

                <!-- OLD: <button class="btn" ...>Edit Profile</button> -->

                <!-- NEW: -->
                <a href="${pageContext.request.contextPath}/client/edit_profile.jsp" class="btn" style="text-align:center; display:block; text-decoration:none;">Edit Profile</a>
            </div>

        </div>
    </main>
</body>
</html>