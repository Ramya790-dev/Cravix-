<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant" %>
<%@ page import="com.tap.model.User" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    List<Restaurant> restaurants =
            (List<Restaurant>) request.getAttribute("allRestaurant");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cravix | Restaurants</title>

    <link rel="icon"
          href="${pageContext.request.contextPath}/images/cravix_logo.png">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
          rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: #fafafa;
            color: #222;
            overflow-x: hidden;
        }

        header {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 25px 70px;
            z-index: 1000;
        }

        .logo img {
            height: 75px;
            transition: 0.3s;
        }

        .logo img:hover {
            transform: scale(1.05);
        }

        nav {
            display: flex;
            gap: 38px;
            align-items: center;
        }

        nav a {
            position: relative;
            color: #fff;
            font-size: 19px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }

        nav a:hover {
            color: #ff6b35;
        }

        nav a::after {
            content: "";
            position: absolute;
            left: 0;
            bottom: -8px;
            width: 0;
            height: 3px;
            background: #ff6b35;
            transition: 0.3s;
        }

        nav a:hover::after {
            width: 100%;
        }

        .hero {
            position: relative;
            height: 520px;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url("${pageContext.request.contextPath}/images/banner.jpg")
                        center / cover no-repeat;
        }

        .hero::before {
            content: "";
            position: absolute;
            inset: 0;
            background: rgba(0, 0, 0, 0.45);
        }

        .hero-content {
            position: relative;
            z-index: 10;
            width: 100%;
            color: #fff;
            text-align: center;
        }

        .hero h1 {
            margin-bottom: 15px;
            font-size: 72px;
            font-weight: 800;
        }

        .hero p {
            margin-bottom: 45px;
            font-size: 30px;
        }

        .search-box {
            width: 900px;
            margin: auto;
            display: flex;
            overflow: hidden;
            border-radius: 60px;
            background: #fff;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.20);
        }

        .search-box input {
            flex: 1;
            padding: 24px;
            border: none;
            outline: none;
            font-size: 22px;
        }

        .search-box button {
            width: 220px;
            border: none;
            background: #ff6b35;
            color: #fff;
            font-size: 22px;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        .search-box button:hover,
        .menu-button:hover {
            background: #ff4d00;
        }

        .section {
            width: 90%;
            margin: 70px auto;
        }

        .section-title {
            margin-bottom: 15px;
            font-size: 48px;
            font-weight: 700;
        }

        .section-sub {
            margin-bottom: 40px;
            color: #777;
            font-size: 20px;
        }

        .restaurant-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 35px;
        }

        .restaurant-card {
            overflow: hidden;
            border-radius: 22px;
            background: #fff;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.12);
            transition: 0.35s;
        }

        .restaurant-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 45px rgba(0, 0, 0, 0.18);
        }

        .restaurant-image {
            position: relative;
            height: 240px;
            overflow: hidden;
        }

        .restaurant-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: 0.4s;
        }

        .restaurant-card:hover .restaurant-image img {
            transform: scale(1.08);
        }

        .rating {
            position: absolute;
            top: 15px;
            right: 15px;
            padding: 7px 12px;
            border-radius: 10px;
            background: #16a34a;
            color: #fff;
            font-size: 15px;
            font-weight: 700;
        }

        .restaurant-details {
            padding: 22px;
        }

        .restaurant-details h2 {
            margin-bottom: 10px;
            font-size: 30px;
        }

        .cuisine {
            min-height: 28px;
            margin-bottom: 20px;
            color: #777;
            font-size: 18px;
        }

        .restaurant-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            font-size: 18px;
        }

        .open {
            color: #16a34a;
            font-weight: 700;
        }

        .closed {
            color: #ef4444;
            font-weight: 700;
        }

        .menu-button {
            display: block;
            width: 100%;
            padding: 15px;
            border-radius: 12px;
            background: #ff6b35;
            color: #fff;
            font-size: 18px;
            font-weight: 700;
            text-align: center;
            text-decoration: none;
            transition: 0.3s;
        }

        .empty {
            grid-column: 1 / -1;
            padding: 80px;
            border-radius: 20px;
            background: #fff;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
        }

        .empty h2 {
            margin-bottom: 15px;
            font-size: 42px;
        }

        .empty p {
            color: #777;
            font-size: 20px;
        }

        footer {
            margin-top: 80px;
            padding: 60px 0;
            background: #1e1e1e;
            color: #fff;
        }

        .footer-container {
            width: 90%;
            max-width: 1300px;
            margin: auto;
            text-align: center;
        }

        .footer-logo {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 15px;
            margin-bottom: 20px;
        }

        .footer-logo img {
            height: 60px;
        }

        .footer-logo h2 {
            font-size: 38px;
            letter-spacing: 2px;
        }

        .footer-container p {
            margin: 10px 0;
            color: #d9d9d9;
            font-size: 18px;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 35px;
            margin: 35px 0;
            flex-wrap: wrap;
        }

        .footer-links a {
            color: #fff;
            font-size: 18px;
            text-decoration: none;
            transition: 0.3s;
        }

        .footer-links a:hover {
            color: #ff6b35;
        }

        footer hr {
            width: 70%;
            height: 1px;
            margin: 30px auto;
            border: none;
            background: #444;
        }

        .copyright {
            color: #bbb;
            font-size: 16px;
        }

        @media (max-width: 1200px) {
            .search-box {
                width: 90%;
            }

            .hero h1 {
                font-size: 55px;
            }
        }

        @media (max-width: 992px) {
            header {
                padding: 20px 30px;
            }

            nav {
                gap: 20px;
            }

            .hero {
                height: 480px;
            }

            .hero h1 {
                font-size: 42px;
            }

            .hero p {
                font-size: 22px;
            }

            .search-box {
                flex-direction: column;
                border-radius: 18px;
            }

            .search-box input,
            .search-box button {
                width: 100%;
            }

            .search-box button {
                padding: 20px;
            }
        }

        @media (max-width: 768px) {
            header {
                flex-direction: column;
                gap: 20px;
            }

            nav {
                justify-content: center;
                flex-wrap: wrap;
            }

            .hero {
                height: 520px;
                padding-top: 100px;
            }

            .hero h1 {
                font-size: 34px;
            }

            .hero p {
                font-size: 18px;
            }

            .section-title {
                font-size: 34px;
            }

            .restaurant-details h2 {
                font-size: 24px;
            }

            .restaurant-card {
                animation: fadeUp 0.6s ease;
            }
        }

        @media (max-width: 480px) {
            header {
                padding: 15px;
            }

            .logo img {
                height: 55px;
            }

            nav {
                gap: 12px;
            }

            nav a {
                font-size: 14px;
            }

            .restaurant-grid {
                grid-template-columns: 1fr;
            }

            .empty {
                padding: 45px 20px;
            }
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>

<body>
    <header>
        <div class="logo">
            <a href="home">
                <img src="${pageContext.request.contextPath}/images/cravix_logo.png"
                     alt="Cravix logo">
            </a>
        </div>

        <nav>
            <a href="home">Home</a>
            <a href="collections">Collections</a>
            <a href="OrderHistoryServlet">Orders</a>
            <a href="ProfileServlet">
                <%= loggedUser != null ? loggedUser.getName() : "Profile" %>
            </a>
            <% if (loggedUser != null) { %>
                <a href="Logout">Logout</a>
            <% } %>
        </nav>
    </header>

    <main>
        <section class="hero">
            <div class="hero-content">
                <h1>Discover the Best Food &amp; Drinks</h1>
                <p>Explore top restaurants across Bengaluru</p>

                <form action="RestaurantServlet" method="get">
                    <div class="search-box">
                        <input type="search"
                               name="search"
                               placeholder="Search restaurants, cuisines or dishes"
                               aria-label="Search restaurants">
                        <button type="submit">Search</button>
                    </div>
                </form>
            </div>
        </section>

        <section class="section">
            <h2 class="section-title">Order food online in your area</h2>
            <p class="section-sub">Choose from the best restaurants near you</p>

            <div class="restaurant-grid">
                <%
                    if (restaurants != null && !restaurants.isEmpty()) {
                        for (Restaurant restaurant : restaurants) {
                %>
                    <article class="restaurant-card">
                        <div class="restaurant-image">
                            <img src="${pageContext.request.contextPath}/<%= restaurant.getImagePath() %>"
     alt="<%= restaurant.getName() %>">
                            <span class="rating">
                                &#9733; <%= restaurant.getRating() %>
                            </span>
                        </div>

                        <div class="restaurant-details">
                            <h2><%= restaurant.getName() %></h2>
                            <p class="cuisine"><%= restaurant.getCuisineType() %></p>

                            <div class="restaurant-info">
                                <span>&#128757; <%= restaurant.getDeliveryTime() %> min</span>
                                <span class="<%= restaurant.isActive() ? "open" : "closed" %>">
                                    <%= restaurant.isActive() ? "Open Now" : "Closed" %>
                                </span>
                            </div>
							<a class="menu-button"
							   href="MenuServlet?restaurantId=<%= restaurant.getRestaurantId() %>">
							    View Menu
							</a>
                        </div>
                    </article>
                <%
                        }
                    } else {
                %>
                    <div class="empty">
                        <h2>No Restaurants Found &#127869;</h2>
                        <p>Please try another search.</p>
                    </div>
                <%
                    }
                %>
            </div>
        </section>
    </main>

    <footer>
        <div class="footer-container">
            <div class="footer-logo">
                <img src="${pageContext.request.contextPath}/images/cravix_logo.png"
                     alt="Cravix logo">
                <h2>CRAVIX</h2>
            </div>

            <p>Delicious food delivered to your doorstep.</p>

            <div class="footer-links">
                <a href="home">Home</a>
                <a href="CollectionsServlet">Collections</a>
                <a href="OrderHistoryServlet">Orders</a>
                <a href="ProfileServlet">Profile</a>
            </div>

            <hr>
            <p class="copyright">
                &copy; 2026 Cravix | Food Delivery Application
            </p>
        </div>
    </footer>
</body>
</html>
