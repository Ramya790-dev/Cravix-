<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>
<%
User user = (User) session.getAttribute("loggedUser");
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Cravix | Home</title>

<link rel="icon"
      type="image/png"
      href="${pageContext.request.contextPath}/images/cravix_logo.png">

</head>
<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:#f8f8f8;
    color:#333;
}

/* ================= NAVBAR ================= */

header{
    position:sticky;
    top:0;
    z-index:1000;
    background:#ffffff;
    box-shadow:0 2px 10px rgba(0,0,0,.1);
}

nav{
    width:90%;
    margin:auto;
    height:75px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

nav h1{
    color:#ff6b00;
    font-size:34px;
}

nav ul{
    display:flex;
    list-style:none;
    gap:35px;
}

nav ul li a{
    text-decoration:none;
    color:#333;
    font-size:17px;
    font-weight:600;
    transition:.3s;
}

nav ul li a:hover{
    color:#ff6b00;
}

/* ================= HERO ================= */

section:nth-of-type(1){
    height:520px;
    background:linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),
    url("images/banner.jpg");
    background-size:cover;
    background-position:center;
    display:flex;
    justify-content:center;
    align-items:center;
    text-align:center;
    color:white;
}

section:nth-of-type(1) h1{
    font-size:55px;
    margin-bottom:20px;
}

section:nth-of-type(1) p{
    font-size:20px;
    margin-bottom:30px;
}

form{
    margin-top:20px;
}

input[type=text]{

    width:500px;
    padding:15px;
    border:none;
    border-radius:8px;
    font-size:17px;
}

button{

    padding:15px 28px;
    border:none;
    background:#ff6b00;
    color:white;
    font-size:16px;
    border-radius:8px;
    cursor:pointer;
    transition:.3s;
}

button:hover{

    background:#e85d00;
}

/* ================= HEADINGS ================= */

section h2{

    text-align:center;
    margin:50px 0 30px;
    font-size:35px;
    color:#333;
}

/* ================= CATEGORY ================= */

section:nth-of-type(2) div{

    width:90%;
    margin:auto;
    display:grid;
    grid-template-columns:repeat(4,1fr);
    gap:25px;
}

section:nth-of-type(2) div div{

    background:white;
    padding:35px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 5px 15px rgba(0,0,0,.1);
    transition:.3s;
}

section:nth-of-type(2) div div:hover{

    transform:translateY(-8px);
}

section:nth-of-type(2) h3{

    font-size:24px;
}

/* ================= FEATURED RESTAURANTS ================= */

section:nth-of-type(3) div{

    width:90%;
    margin:auto;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:30px;
}

article{

    background:white;
    border-radius:15px;
    overflow:hidden;
    box-shadow:0 5px 15px rgba(0,0,0,.12);
    transition:.3s;
}

article:hover{

    transform:translateY(-8px);
}

article img{

    width:100%;
    height:220px;
    object-fit:cover;
}

article h3{

    margin:15px;
}

article p{

    margin:10px 15px;
}

article button{

    margin:15px;
}

/* ================= WHY CHOOSE ================= */

section:nth-of-type(4){

    width:90%;
    margin:60px auto;
}

section:nth-of-type(4) ul{

    display:grid;
    grid-template-columns:repeat(2,1fr);
    gap:20px;
    list-style:none;
}

section:nth-of-type(4) li{

    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 4px 12px rgba(0,0,0,.1);
}

/* ================= REVIEWS ================= */

blockquote{

    width:80%;
    margin:20px auto;
    background:white;
    padding:20px;
    border-left:6px solid #ff6b00;
    box-shadow:0 4px 10px rgba(0,0,0,.1);
}

/* ================= FOOTER ================= */

footer{

    background:#222;
    color:white;
    text-align:center;
    padding:50px 20px;
    margin-top:60px;
}

footer h3{

    margin-bottom:15px;
}

footer p{

    margin:10px 0;
}

/* ================= RESPONSIVE ================= */

@media(max-width:768px){

nav{

    flex-direction:column;
    height:auto;
    padding:20px;
}

nav ul{

    flex-direction:column;
    align-items:center;
    margin-top:20px;
}

section:nth-of-type(2) div{

    grid-template-columns:repeat(2,1fr);
}

input[type=text]{

    width:90%;
}

.hero{

    height:520px;
    background:
    linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),
    url("images/banner.jpg");

    background-size:cover;
    background-position:center;

    display:flex;
    justify-content:center;
    align-items:center;

    text-align:center;
    color:white;
}

.hero-content{
    width:70%;
}

}
.logo{
    display:flex;
    align-items:center;
}

.logo img{
    height:70px;
    width:auto;
    object-fit:contain;
    cursor:pointer;
}

.reward-card{

    width:90%;
    margin:25px auto;

    background:linear-gradient(135deg,#ff6b00,#ff914d);

    color:white;

    padding:20px;

    border-radius:15px;

    display:flex;

    justify-content:space-between;

    align-items:center;

    box-shadow:0 8px 20px rgba(0,0,0,.15);
}

.reward-card h2{

    font-size:32px;
}

.reward-card h3{

    margin-bottom:10px;
}

</style>
<body>

    <!-- ================= Navigation ================= -->

    <header>

        <nav>

		<div class="logo">

    <a href="home">

        <img src="${pageContext.request.contextPath}/images/cravix_logo.png"
             alt="Cravix Logo">

    </a>

</div>
		
		
		    
            <ul>

                <li><a href="home">Home</a></li>

                <li><a href="collections">Collections</a></li>

                <li><a href="OrderHistoryServlet">Orders</a></li>

                <li><a href="ProfileServlet">Profile</a></li>

                <li><a href="Logout">Logout</a></li>

            </ul>

        </nav>

    </header>
    
    <div class="reward-card">

    <h3>🪙 Cravix Rewards</h3>

    <p>
        Welcome,
        <b><%= user.getUsername() %></b>
    </p>

    <h2><%= user.getCoins() %> Coins</h2>

</div>

    <!-- ================= Hero Section ================= -->

    <section class="hero">

    <div class="hero-content">

        <h1>Delicious Food Delivered to Your Doorstep</h1>

        <p>
            Order from the best restaurants with fast delivery,
            exclusive offers, and delicious meals.
        </p>

        <form action="RestaurantServlet" method="get">

            <input type="text"
                   name="search"
                   placeholder="Search restaurants or cuisines">

            <button type="submit">Search</button>

        </form>

        <br>

        <a href="RestaurantServlet">
            <button>Explore Restaurants</button>
        </a>

    </div>

</section>
    <!-- ================= Categories ================= -->

    <section>

        <h2>Explore by Category</h2>

        <div>

            <div>
                <h3>🍕 Pizza</h3>
            </div>

            <div>
                <h3>🍔 Burgers</h3>
            </div>

            <div>
                <h3>🍛 Biryani</h3>
            </div>

            <div>
                <h3>☕ Cafe</h3>
            </div>

            <div>
                <h3>🍰 Bakery</h3>
            </div>

            <div>
                <h3>🍜 Chinese</h3>
            </div>

            <div>
                <h3>🥗 Healthy Food</h3>
            </div>

            <div>
                <h3>🍨 Desserts</h3>
            </div>

        </div>

    </section>

    <!-- ================= Featured Restaurants ================= -->

    <section>

        <h2>Featured Restaurants</h2>

        <div>

            <article>

                <img src="images/lupa.jpg" alt="LUPA">

                <h3>LUPA</h3>

                <p>Modern European</p>

                <p>⭐ 4.3</p>

                <a href="RestaurantServlet">
                    <button>View Restaurants</button>
                </a>

            </article>

            <article>

                <img src="images/spiceterrace.jpg" alt="Spice Terrace">

                <h3>Spice Terrace</h3>

                <p>North Indian</p>

                <p>⭐ 4.3</p>

                <a href="RestaurantServlet">
                    <button>View Restaurants</button>
                </a>

            </article>

            <article>

                <img src="images/shiro.jpg" alt="Shiro">

                <h3>Shiro Bengaluru</h3>

                <p>Pan Asian</p>

                <p>⭐ 4.4</p>

                <a href="RestaurantServlet">
                    <button>View Restaurants</button>
                </a>

            </article>

            <article>

                <img src="images/karavalli.jpg" alt="Karavalli">

                <h3>Karavalli</h3>

                <p>South Indian</p>

                <p>⭐ 4.5</p>

                <a href="RestaurantServlet">
                    <button>View Restaurants</button>
                </a>

            </article>

        </div>

    </section>

    <!-- ================= Why Choose Cravix ================= -->

    <section>

        <h2>Why Choose Cravix?</h2>

        <ul>

            <li>🚀 Fast Delivery</li>

            <li>🍽️ Premium Restaurants</li>

            <li>💳 Secure Payments</li>

            <li>🎉 Exclusive Offers</li>

        </ul>

    </section>

    <!-- ================= Customer Reviews ================= -->

    <section>

        <h2>What Our Customers Say</h2>

        <blockquote>
            ⭐⭐⭐⭐⭐ Amazing food and super fast delivery!
        </blockquote>

        <blockquote>
            ⭐⭐⭐⭐⭐ Great restaurant collection and easy ordering.
        </blockquote>

        <blockquote>
            ⭐⭐⭐⭐⭐ Best food delivery experience.
        </blockquote>

    </section>

    <!-- ================= Footer ================= -->

    <footer>

        <h3>About Cravix</h3>

        <p>
            Cravix is a food delivery platform that connects customers
            with the best restaurants in their city.
        </p>

        <p>Email : support@cravix.com</p>

        <p>Phone : +91 9876543210</p>

        <p>&copy; 2026 Cravix. All Rights Reserved.</p>

    </footer>

</body>
</html>