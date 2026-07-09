<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Menu"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cravix | Menu</title>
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
    background:#f6f6f6;
}

/* ================= NAVBAR ================= */

/* ================= NAVBAR ================= */

nav{
    width:100%;
    height:90px;
    background:#ffffff;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 60px;
    box-shadow:0 2px 12px rgba(0,0,0,.08);
    position:sticky;
    top:0;
    z-index:1000;
}

.logo img{
    height:60px;
    width:auto;
}

.nav-links{
    display:flex;
    list-style:none;
    gap:35px;
    align-items:center;
}

.nav-links li{
    list-style:none;
}

.nav-links a{
    text-decoration:none;
    color:#222;
    font-size:18px;
    font-weight:600;
    transition:.3s;
    position:relative;
}

.nav-links a:hover{
    color:#ff6b00;
}

.nav-links a::after{
    content:"";
    position:absolute;
    left:0;
    bottom:-6px;
    width:0;
    height:3px;
    background:#ff6b00;
    transition:.3s;
}

.nav-links a:hover::after{
    width:100%;
}

/* ================= TITLE ================= */

.title{
    text-align:center;
    margin:40px 0;
}

.title h1{
    font-size:42px;
    color:#222;
}

.title p{
    margin-top:10px;
    color:#666;
    font-size:17px;
}

/* ================= MENU GRID ================= */

.container{
    width:90%;
    margin:auto;
    margin-bottom:50px;
}

.menu-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(320px,1fr));
    gap:30px;
}

/* ================= CARD ================= */

.card{

    background:#fff;

    border-radius:15px;

    overflow:hidden;

    box-shadow:0 8px 20px rgba(0,0,0,.12);

    transition:.3s;

}

.card:hover{

    transform:translateY(-8px);

}

.card img{

    width:100%;

    height:230px;

    object-fit:cover;

    transition:.4s;

}

.card:hover img{

    transform:scale(1.05);

}

.content{

    padding:20px;

}

.content h2{

    color:#222;

    margin-bottom:10px;

}

/* Category */

.badge{

    display:inline-block;

    background:#ffe7d6;

    color:#ff6b00;

    padding:6px 14px;

    border-radius:20px;

    font-size:13px;

    font-weight:bold;

    margin-bottom:15px;

}

/* Description */

.desc{

    color:#666;

    line-height:1.6;

    margin-bottom:15px;

}

/* Price */

.price{

    color:#ff6b00;

    font-size:26px;

    font-weight:bold;

    margin-bottom:10px;

}

/* Availability */

.available{

    color:green;

    font-weight:bold;

}

.unavailable{

    color:red;

    font-weight:bold;

}

/* Button */

.btn{

    display:block;

    text-align:center;

    margin-top:18px;

    padding:13px;

    background:#ff6b00;

    color:white;

    text-decoration:none;

    border-radius:8px;

    font-weight:bold;

    transition:.3s;

}

.btn:hover{

    background:#e65c00;

}

/* Footer */

footer{

    background:#222;

    color:white;

    text-align:center;

    padding:20px;

    margin-top:50px;

}

</style>

</head>

<body>

<!-- NAVBAR -->

<header>

    <nav>

        <a href="RestaurantServlet" class="logo">
            <img src="${pageContext.request.contextPath}/images/cravix_logo.png"
                 alt="Cravix Logo">
        </a>

        <ul class="nav-links">

            <li><a href="RestaurantServlet">Home</a></li>

            <li><a href="collections">Collections</a></li>

            <li><a href="ViewCartServlet">Cart</a></li>

            <li><a href="ProfileServlet">Profile</a></li>

            <li><a href="OrderHistoryServlet">Orders</a></li>

            <li><a href="Logout">Logout</a></li>

        </ul>

    </nav>

</header>

<!-- TITLE -->
<div class="title">
<h1>Restaurant Menu</h1>
<p>Freshly prepared dishes for you</p>
</div>

<div class="container">
<div class="menu-grid">

<%
List<Menu> menuList=(List<Menu>)request.getAttribute("menuList");
if(menuList!=null && !menuList.isEmpty()){
    for(Menu menu:menuList){
%>
<div class="card">
<img src="${pageContext.request.contextPath}/<%=menu.getImagePath()%>" alt="<%=menu.getItemName()%>">
<div class="content">
<h2><%=menu.getItemName()%></h2>
<span class="badge"><%=menu.getCategory()%></span>
<p class="desc"><%=menu.getDescription()%></p>
<div class="price">₹ <%=menu.getPrice()%></div>
<p class="<%=menu.isAvailable() ? "available" : "unavailable"%>">
<%=menu.isAvailable() ? "🟢 Available" : "🔴 Out of Stock"%>
</p>

<form action="CartServlet" method="post">
    <input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">
    <button type="submit" class="btn">Add to Cart</button>
</form>

</div>
</div>
<%
    }
}else{
%>
<h2 style="text-align:center;color:#666">No Menu Items Available</h2>
<%
}
%>

</div>
</div>

<footer>
© 2026 Cravix | Delicious Food Delivered to Your Doorstep
</footer>

</body>
</html>
