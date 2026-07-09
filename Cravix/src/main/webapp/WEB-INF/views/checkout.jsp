<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.User" %>
<%
Double cartTotal = (Double)request.getAttribute("cartTotal");
Double deliveryFee = (Double)request.getAttribute("deliveryFee");
Double gst = (Double)request.getAttribute("gst");
Double finalAmount = (Double)request.getAttribute("finalAmount");

if(cartTotal == null) cartTotal = 0.0;
if(deliveryFee == null) deliveryFee = 0.0;
if(gst == null) gst = 0.0;
if(finalAmount == null) finalAmount = 0.0;
%>
<%
User loggedUser = (User) session.getAttribute("loggedUser");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Cravix | Checkout</title>
<link rel="icon"
      type="image/png"
      href="${pageContext.request.contextPath}/images/cravix_logo.png">



<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}

body{
background:#f5f5f5;
}

.container{

width:80%;
margin:40px auto;
background:white;
padding:35px;
border-radius:12px;
box-shadow:0 5px 15px rgba(0,0,0,.15);

}

h1{

text-align:center;
margin-bottom:30px;
color:#ff6b00;

}

.section{

margin-bottom:25px;

}

.section h3{

margin-bottom:15px;

}

input,
textarea,
select{

width:100%;
padding:12px;
margin-top:8px;
border:1px solid #ccc;
border-radius:8px;
font-size:16px;

}

.summary{

margin-top:25px;
padding:20px;
background:#fafafa;
border-radius:10px;

}

.summary p{

display:flex;
justify-content:space-between;
margin:10px 0;
font-size:18px;

}

.total{

font-size:22px;
font-weight:bold;
color:#ff6b00;

}

.place-order{

width:100%;
margin-top:30px;
padding:15px;
background:#ff6b00;
color:white;
border:none;
border-radius:8px;
font-size:20px;
cursor:pointer;

}

.place-order:hover{

background:#e65c00;

}

</style>

</head>

<body>

<div class="container">

<h1>Checkout</h1>

<form action="PaymentServlet" method="get">

<div class="section">

<h3>Delivery Address</h3>

<textarea name="address"
rows="4"
placeholder="Enter Delivery Address"
required></textarea>

</div>


<div class="summary">

<h3>Order Summary</h3>

<p>
<span>Cart Total</span>
<span>₹ <%= String.format("%.2f", cartTotal) %></span>
</p>

<p>
<span>Delivery Fee</span>
<span>₹ <%= String.format("%.2f", deliveryFee) %></span>
</p>

<p>
<span>GST (5%)</span>
<span>₹ <%= String.format("%.2f", gst) %></span>
</p>

<hr style="margin:15px 0;">

<p class="total">

<span>Total Payable</span>

<span>₹ <%= String.format("%.2f", finalAmount) %></span>

</p>

</div>
<hr>

<h3>🪙 Cravix Rewards</h3>

<p>
Available Coins :
<b><%= loggedUser.getCoins() %></b>
</p>

<%
if(loggedUser.getCoins() >= 100){
%>

<label>

<input type="checkbox"
       name="redeemCoins"
       value="yes">

Redeem <b>100 Coins</b> and get
<b>₹50 OFF</b>

</label>

<%
}
else{
%>

<p style="color:red;">
You need at least <b>100 Coins</b> to redeem rewards.
</p>

<%
}
%>

<br><br>
<input type="hidden"
       name="amount"
       value="<%= finalAmount %>">
<button class="place-order">
    Continue to Payment →
</button>

</form>

</div>

</body>

</html>