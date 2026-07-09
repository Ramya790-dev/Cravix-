<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
String amount = (String)request.getAttribute("amount");

if(amount == null){
    amount = "0";
}

String address = (String)request.getAttribute("address");
String redeemCoins = (String)request.getAttribute("redeemCoins");
String paymentMode = (String)request.getAttribute("paymentMode");

if(address == null){
    address = "";
}

if(redeemCoins == null){
    redeemCoins = "no";
}

if(paymentMode == null){
    paymentMode = "UPI";
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Cravix | Payment</title>

<link rel="icon"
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

header{
    background:#ff6b00;
    color:white;
    padding:18px;
    font-size:28px;
    font-weight:bold;
    text-align:center;
}

.container{
    width:90%;
    max-width:950px;
    margin:40px auto;
    display:flex;
    gap:30px;
}

.left{
    flex:2;
    background:#fff;
    padding:30px;
    border-radius:15px;
    box-shadow:0 8px 25px rgba(0,0,0,.08);
    height:fit-content;
}

.right{
    width:330px;
    background:#fff;
    border-radius:15px;
    padding:30px;
    box-shadow:0 8px 25px rgba(0,0,0,.08);
    height:fit-content;
}

h2{
    margin-bottom:20px;
    color:#333;
}

.payment-option{
    display:flex;
    align-items:center;
    gap:10px;
    border:1px solid #ddd;
    border-radius:10px;
    padding:14px 18px;
    margin-bottom:15px;
    cursor:pointer;
    transition:.3s;
    font-size:17px;
}

.payment-option:hover{
    border:2px solid #ff6b00;
    background:#fff8f2;
}

.payment-option input{
    margin-right:5px;
}
.form-section{
    display:none;
    margin-top:20px;
}

input[type=text],
input[type=password]{
    width:100%;
    padding:12px;
    margin:10px 0;
    border:1px solid #ccc;
    border-radius:8px;
}

.pay-btn{
    width:100%;
    padding:16px;
    border:none;
    border-radius:10px;
    background:#ff6b00;
    color:white;
    font-size:20px;
    font-weight:bold;
    cursor:pointer;
}

.pay-btn:hover{
    background:#e65c00;
}

.summary{
    line-height:2;
}

.amount{
    font-size:34px;
    font-weight:bold;
    color:#ff6b00;
    margin:15px 0;
}

.secure{
    margin-top:20px;
    text-align:center;
    color:green;
    font-weight:bold;
}

</style>

</head>

<body>

<header>

💳 Cravix Secure Payment

</header>

<form action="PlaceOrderServlet" method="post">

<input type="hidden"
       name="address"
       value="<%= address %>">

<input type="hidden"
       name="redeemCoins"
       value="<%= redeemCoins %>">

<input type="hidden"
       name="finalAmount"
       value="<%= amount %>">
<div class="container">

<div class="left">

<h2>Choose Payment Method</h2>

<label class="payment-option">

<input type="radio"
       name="paymentMode"
       value="UPI"
       checked
       onclick="showForm('upi')">

📱 UPI

</label>

<label class="payment-option">

<input type="radio"
       name="paymentMode"
       value="Credit Card"
       onclick="showForm('card')">

💳 Credit Card

</label>

<label class="payment-option">

<input type="radio"
       name="paymentMode"
       value="Debit Card"
       onclick="showForm('card')">

💳 Debit Card

</label>

<label class="payment-option">

<input type="radio"
       name="paymentMode"
       value="Net Banking"
       onclick="showForm('net')">

🏦 Net Banking

</label>

<label class="payment-option">

<input type="radio"
       name="paymentMode"
       value="Wallet"
       onclick="showForm('wallet')">

👛 Wallet

</label>

<label class="payment-option">

<input type="radio"
       name="paymentMode"
       value="Cash On Delivery"
       onclick="showForm('cod')">

💵 Cash On Delivery

</label>

<!-- UPI -->

<div id="upi" class="form-section" style="display:block;">

<input type="text"
       name="upiId"
       placeholder="Enter UPI ID">

</div>

<!-- Card -->

<div id="card" class="form-section">

<input type="text"
       name="cardNumber"
       placeholder="Card Number">

<input type="text"
       name="cardHolder"
       placeholder="Card Holder Name">

<input type="text"
       name="expiry"
       placeholder="Expiry (MM/YY)">

<input type="password"
       name="cvv"
       placeholder="CVV">

</div>

<!-- Net Banking -->

<div id="net" class="form-section">

<input type="text"
       name="bankName"
       placeholder="Bank Name">

</div>

<!-- Wallet -->

<div id="wallet" class="form-section">

<input type="text"
       name="walletNumber"
       placeholder="Wallet Number">

</div>

<!-- Cash On Delivery -->

<div id="cod" class="form-section">

<p style="margin-top:20px;">

You will pay after delivery.

</p>

</div>

</div>

<div class="right">

    <h2>Payment Summary</h2>

    <div class="summary">

        <h3>Order Summary</h3>

        <hr><br>

        <p><strong>Amount Payable</strong></p>

        <div class="amount">

            ₹ <%= amount %>

        </div>

        <hr><br>

        <p>✔ 256-bit SSL Encryption</p>

        <p>✔ Secure Payment Gateway</p>

        <p>✔ Instant Order Confirmation</p>

        <p>✔ 100% Safe Transactions</p>

        <div class="secure">

            🔒 Powered by Cravix Payments

        </div>

        <button type="submit" class="pay-btn">

            Pay Securely

        </button>

    </div>

</div>

</div>

</form>

<br>

<div style="text-align:center; margin-bottom:30px;">

    <a href="CheckoutServlet"
       style="text-decoration:none;
              color:#ff6b00;
              font-weight:bold;
              font-size:16px;">

        ← Back to Checkout

    </a>

</div>

<script>

function showForm(id){

    let forms = document.getElementsByClassName("form-section");

    for(let i=0;i<forms.length;i++){

        forms[i].style.display="none";

    }

    document.getElementById(id).style.display="block";

}

</script>

</body>

</html>