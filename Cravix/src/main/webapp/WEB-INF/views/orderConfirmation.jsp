<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cravix | Order Confirmation</title>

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
}
/* ================= NAVBAR ================= */

header{
    width:100%;
    height:85px;
    background:#ffffff;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 60px;
    box-shadow:0 3px 10px rgba(0,0,0,.08);
    position:sticky;
    top:0;
    z-index:1000;
}

.logo{
    display:flex;
    align-items:center;
}

.logo img{
    height:60px;
    width:auto;
}

.nav-links{
    display:flex;
    align-items:center;
    gap:35px;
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
    border-radius:5px;
    transition:.3s;
}

.nav-links a:hover::after{
    width:100%;
}

/* ================= MAIN ================= */

.container{
    width:90%;
    max-width:750px;
    margin:60px auto;
}

.card{

    background:white;
    border-radius:15px;
    padding:40px;
    box-shadow:0 5px 20px rgba(0,0,0,.1);
    text-align:center;

}

.success{

    font-size:70px;
    color:#28a745;
}

h1{

    margin-top:15px;
    color:#333;
}

.subtitle{

    color:#666;
    margin-top:8px;
    margin-bottom:30px;
}

.details{

    text-align:left;
    margin-top:20px;
}

.row{

    display:flex;
    justify-content:space-between;
    padding:15px 0;
    border-bottom:1px solid #eee;
}

.row:last-child{

    border:none;
}

.label{

    font-weight:bold;
    color:#555;
}

.value{

    color:#333;
}

.amount{

    color:#ff6b00;
    font-size:22px;
    font-weight:bold;
}

.success-text{

    color:#28a745;
    font-weight:bold;
}

.pending{

    color:#ff9800;
    font-weight:bold;
}

/* ================= BUTTONS ================= */

.buttons{

    margin-top:35px;
}

.btn{

    display:inline-block;
    padding:12px 25px;
    text-decoration:none;
    border-radius:8px;
    font-weight:bold;
    margin:10px;
}

.primary{

    background:#ff6b00;
    color:white;
}

.primary:hover{

    background:#e65c00;
}

.secondary{

    background:#444;
    color:white;
}

.secondary:hover{

    background:#222;
}

/* ================= FOOTER ================= */

footer{

    margin-top:60px;
    background:#222;
    color:white;
    text-align:center;
    padding:18px;
}

</style>

</head>

<body>

<header>

    <a href="RestaurantServlet" class="logo">
        <img src="${pageContext.request.contextPath}/images/cravix_logo.png"
             alt="Cravix Logo">
    </a>

    <div class="nav-links">
        <a href="RestaurantServlet">Home</a>
        <a href="collections">Collections</a>
        <a href="ProfileServlet">Profile</a>
        <a href="ViewCartServlet">Cart</a>
        <a href="Logout">Logout</a>
    </div>

</header>

<div class="container">

<div class="card">

<div class="success">✔</div>

<h1>Order Placed Successfully!</h1>

<p class="subtitle">
Thank you for ordering with Cravix.
Your food is being prepared.
</p>

<div class="details">

<div class="row">
<div class="label">Order ID</div>
<div class="value">${orderId}</div>
</div>

<div class="row">
<div class="label">Payment Method</div>
<div class="value">${paymentMethod}</div>
</div>

<div class="row">
<div class="label">Transaction ID</div>
<div class="value">${transactionId}</div>
</div>

<div class="row">
<div class="label">Payment Status</div>

<div class="value">

<%
String status=(String)request.getAttribute("paymentStatus");

if(status!=null && status.equalsIgnoreCase("Success")){
%>

<span class="success-text"><%=status%></span>

<%
}else{
%>

<span class="pending"><%=status%></span>

<%
}
%>

</div>

</div>

<div class="row">

<div class="label">Final Amount</div>

<div class="amount">

₹ ${finalAmount}

</div>

</div>

<div class="row">

<div class="label">Coins Earned</div>

<div class="value">

${earnedCoins}

</div>

</div>

<div class="row">

<div class="label">Current Coin Balance</div>

<div class="value">

${coinBalance}

</div>

</div>

</div>

<div class="buttons">

<a href="OrderHistoryServlet" class="btn primary">
View Orders
</a>

<a href="RestaurantServlet" class="btn secondary">
Continue Shopping
</a>

</div>

</div>

</div>

<footer>

© 2026 Cravix | Food Delivery Application

</footer>

</body>
