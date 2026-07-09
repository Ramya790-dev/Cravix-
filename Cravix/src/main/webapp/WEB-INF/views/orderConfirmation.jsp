<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Order"%>

<%
List<Order> orderList = (List<Order>) request.getAttribute("orderList");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Cravix | Order History</title>

<link rel="icon"
      type="image/png"
      href="${pageContext.request.contextPath}/images/cravix_logo.png">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,Helvetica,sans-serif;
}

body{
    background:#f5f5f5;
    min-height:100vh;
    display:flex;
    flex-direction:column;
}

/* ================= HEADER ================= */

header{
    background:#ff6b00;
    color:white;
    padding:15px 60px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.logo img{
    height:45px;
}

.nav-links a{

    color:white;

    text-decoration:none;

    margin-left:25px;

    font-weight:bold;

    transition:.3s;
}

.nav-links a:hover{

    opacity:.8;
}

/* ================= CONTAINER ================= */

.container{

    width:90%;

    max-width:1000px;

    margin:40px auto;

    flex:1;
}

.heading{

    text-align:center;

    margin-bottom:30px;
}

.heading h2{

    font-size:35px;

    color:#333;
}

.heading p{

    color:#666;

    margin-top:8px;
}

/* ================= ORDER CARD ================= */

.order-card{

    background:white;

    border-radius:12px;

    padding:25px;

    margin-bottom:20px;

    display:flex;

    justify-content:space-between;

    align-items:center;

    flex-wrap:wrap;

    box-shadow:0 5px 15px rgba(0,0,0,.08);
}

.order-info{

    flex:2;
}

.order-info h3{

    color:#333;

    margin-bottom:12px;
}

.order-info p{

    margin:6px 0;

    color:#666;
}

.order-status{

    text-align:right;
}

/* ================= STATUS ================= */

.status{

    display:inline-block;

    padding:8px 18px;

    border-radius:20px;

    font-size:14px;

    font-weight:bold;

    margin-bottom:15px;
}

.pending{

    background:#fff3cd;

    color:#856404;
}

.delivered{

    background:#d4edda;

    color:#155724;
}

.cancelled{

    background:#f8d7da;

    color:#721c24;
}

/* ================= TOTAL ================= */

.total{

    color:#ff6b00;

    font-size:22px;

    font-weight:bold;

    margin-bottom:15px;
}

/* ================= BUTTON ================= */

.btn{

    display:inline-block;

    background:#ff6b00;

    color:white;

    text-decoration:none;

    padding:10px 20px;

    border-radius:8px;

    font-weight:bold;

    transition:.3s;
}

.btn:hover{

    background:#e65c00;
}

/* ================= EMPTY ================= */

.empty{

    background:white;

    padding:60px;

    text-align:center;

    border-radius:12px;

    box-shadow:0 5px 15px rgba(0,0,0,.08);
}

.empty h2{

    color:#333;

    margin-bottom:10px;
}

.empty p{

    color:#666;

    margin-bottom:25px;
}

/* ================= FOOTER ================= */

footer{

    background:#222;

    color:white;

    text-align:center;

    padding:18px;
}

/* ================= RESPONSIVE ================= */

@media(max-width:768px){

header{

    flex-direction:column;

    gap:15px;
}

.nav-links{

    display:flex;

    flex-wrap:wrap;

    justify-content:center;
}

.order-card{

    flex-direction:column;

    align-items:flex-start;
}

.order-status{

    width:100%;

    text-align:left;

    margin-top:20px;
}

}

</style>

</head>

<body>

<header>

<a href="home" class="logo">

<img src="${pageContext.request.contextPath}/images/cravix_logo.png"
alt="Cravix">

</a>

<div class="nav-links">

<a href="home">Home</a>

<a href="collections">Collections</a>

<a href="ProfileServlet">Profile</a>

<a href="ViewCartServlet">Cart</a>

<a href="Logout">Logout</a>

</div>

</header>

<div class="container">

<div class="heading">

<h2>My Orders</h2>

<p>

Total Orders :
<strong><%= orderList != null ? orderList.size() : 0 %></strong>

</p>

</div>

<%
if(orderList != null && !orderList.isEmpty()){

for(Order order : orderList){

String status = order.getStatus();

String css = "pending";

if("Delivered".equalsIgnoreCase(status)){
    css="delivered";
}
else if("Cancelled".equalsIgnoreCase(status)){
    css="cancelled";
}
%>

<div class="order-card">

<div class="order-info">

<h3>

🍽️ Order #<%=order.getOrderId()%>

</h3>

<p>

<strong>Date :</strong>

<%= order.getOrderDate()!=null ?
order.getOrderDate().toLocalDate() : "-" %>

</p>

<p>

<strong>Payment :</strong>

<%=order.getPaymentMode()%>

</p>

<p>

<strong>Delivery Address :</strong>

<%=order.getDeliveryAddress()!=null ?
order.getDeliveryAddress() :
"Not Available"%>

</p>

</div>

<div class="order-status">

<div class="status <%=css%>">

<%=status!=null ? status : "Pending"%>

</div>

<div class="total">

₹ <%=String.format("%.2f",order.getTotalAmount())%>

</div>

<a href="collections" class="btn">

Order Again

</a>

</div>

</div>

<%
}

}else{
%>

<div class="empty">

<h2>

🍽️ No Orders Yet

</h2>

<p>

Looks like you haven't placed your first order.

</p>

<a href="collections" class="btn">

Browse Restaurants

</a>

</div>

<%
}
%>

</div>

<footer>

© 2026 Cravix | Food Delivery Application

</footer>

</body>

</html>