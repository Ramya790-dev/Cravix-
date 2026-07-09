<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Collection"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cravix | Collections</title>
<link rel="icon"
      type="image/png"
      href="${pageContext.request.contextPath}/images/cravix_logo.png">


<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background:#f5f5f5;
}

/* Navbar */

/* ================= NAVBAR ================= */

nav{
    width:100%;
    height:90px;
    background:#ffffff;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 70px;
    box-shadow:0 3px 12px rgba(0,0,0,.12);
    position:sticky;
    top:0;
    z-index:999;
}

.logo{
    display:flex;
    align-items:center;
}

.logo img{
    height:60px;
    width:auto;
}

nav ul{
    display:flex;
    list-style:none;
    align-items:center;
}

nav ul li{
    margin-left:35px;
}

nav ul li a{
    color:#ff6b00;
    text-decoration:none;
    font-size:18px;
    font-weight:600;
    transition:.3s;
}

nav ul li a:hover{
    color:#e65c00;
}
/* ================= HERO ================= */

.hero{
    height:500px;
    background:
        linear-gradient(rgba(0,0,0,.55), rgba(0,0,0,.55)),
        url("${pageContext.request.contextPath}/images/hero-bg.jpg");
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;

    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;

    text-align:center;
    color:#fff;
}

.hero h1{
    font-size:68px;
    font-weight:700;
    margin-bottom:20px;
}

.hero p{
    font-size:24px;
    margin-top:20px;
}

.search-box{
    margin-top:35px;
}

/* Heading */

.heading{
    text-align:center;
    margin:40px 0;
}

.heading h1{
    color:#333;
    font-size:40px;
}

.heading p{
    color:#666;
    margin-top:10px;
}

/* Cards */

.container{
    width:90%;
    max-width:1400px;
    margin:40px auto;

    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(320px, 1fr));
    gap:30px;
}

.card{
    background:#fff;
    border-radius:15px;
    overflow:hidden;
    box-shadow:0 6px 18px rgba(0,0,0,.15);
    transition:0.3s;
}

.card{

    transition:.4s ease;
}

.card:hover{

transform:translateY(-12px);

box-shadow:0 18px 35px rgba(0,0,0,.22);

}
.card img{
    width:100%;
    height:220px;
    object-fit:cover;
    display:block;
}

.content{

    padding:20px;
}

.content h2{

    color:#222;
    margin-bottom:10px;
}

.content p{

    color:#666;
    line-height:1.6;
    margin-bottom:20px;
}

.btn{

    display:inline-block;

    padding:12px 28px;

    background:#ff6b00;

    color:white;

    text-decoration:none;

    border-radius:30px;

    font-weight:bold;

    transition:.3s;
    
    font-size:16px;
}

.btn:hover{

    background:#e85d00;

    transform:scale(1.05);
}

footer{

    margin-top:60px;

    background:#222;

    color:white;

    text-align:center;

    padding:40px;
}

footer h3{

    color:#ff6b00;

    margin-bottom:10px;

    font-size:26px;
}

footer p{

    margin:8px 0;
}



.search-box{

    display:flex;

    width:650px;

    background:white;

    border-radius:50px;

    overflow:hidden;

    margin-top:35px;

    box-shadow:0 8px 20px rgba(0,0,0,.25);
}

.search-box input{

    flex:1;

    padding:18px;

    border:none;

    outline:none;

    font-size:17px;
}

.search-box button{

    width:150px;

    border:none;

    background:#ff6b00;

    color:white;

    font-size:17px;

    font-weight:bold;

    cursor:pointer;

    transition:.3s;
}

.search-box button:hover{

    background:#e65c00;
}



</style>

</head>
<body>

<nav>

    <div class="logo">
        <img src="${pageContext.request.contextPath}/images/cravix_logo.png"
             alt="Cravix Logo">
    </div>

    <ul>
        <li><a href="home">Home</a></li>
        <li><a href="collections">Collections</a></li>
        <li><a href="RestaurantServlet">Restaurants</a></li>
        <li><a href="ProfileServlet">Profile</a></li>
        <li><a href="ViewCartServlet">Cart</a></li>
        <li><a href="Logout">Logout</a></li>
    </ul>

</nav>

<section class="hero">

    <h1>🍽 Explore Curated Food Collections</h1>
    <div class="search-box">

<input
type="text"
placeholder="Search collections...">

<button>

Search

</button>

</div>

    <p>
        Discover the best restaurants and cuisines specially selected for every craving.
    </p>

</section>


<div class="container">

<%
List<Collection> collections =
(List<Collection>)request.getAttribute("collections");

if(collections != null && !collections.isEmpty()){

    for(Collection c : collections){
%>

<div class="card">

    <img src="<%= c.getImagePath() %>" alt="<%= c.getCollectionName() %>">

    <div class="content">

        <h2><%= c.getCollectionName() %></h2>

        <p><%= c.getDescription() %></p>

        <a href="RestaurantServlet?collectionId=<%= c.getCollectionId() %>"
           class="btn">

            Explore

        </a>

    </div>

</div>

<%
    }

}else{
%>

<div style="grid-column:1/-1;text-align:center;padding:60px;">

    <h2>No Collections Available</h2>

    <p>Please check again later.</p>

</div>

<%
}
%>

</div>

</div>

<footer>

<h3>Cravix</h3>

<p>Fresh Food • Fast Delivery • Happy Customers</p>

<p>© 2026 Cravix. All Rights Reserved.</p>

</footer>

</body>
</html>
