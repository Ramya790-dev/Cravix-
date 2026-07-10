<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Order"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cravix | Order History</title>
<link rel="icon"
      type="image/png"
      href="${pageContext.request.contextPath}/images/cravix_logo.png">


<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    body {
        background: #f5f5f5;
        display: flex;
        flex-direction: column;
        min-height: 100vh;
    }

   /* ================= NAVBAR ================= */

nav{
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
    list-style:none;
    gap:35px;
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
    border-radius:5px;
    transition:.3s;
}

.nav-links a:hover::after{
    width:100%;
}

    .container {
        flex: 1;
        width: 90%;
        max-width: 1000px;
        margin: 40px auto;
    }

    .heading {
        text-align: center;
        margin-bottom: 30px;
    }

    .heading h2 {
        color: #333;
        font-size: 34px;
    }

    .order-card {
        background: white;
        border-radius: 12px;
        padding: 25px;
        margin-bottom: 20px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
    }

    .order-info {
        flex: 2;
        min-width: 250px;
    }

    .order-info h3 {
        color: #333;
        margin-bottom: 5px;
        font-size: 20px;
    }

    .order-info p {
        color: #666;
        font-size: 15px;
        margin-bottom: 3px;
    }

    .order-status {
        flex: 1;
        text-align: right;
        min-width: 150px;
    }

    .status-badge {
        display: inline-block;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 14px;
        font-weight: bold;
        margin-bottom: 10px;
    }

    .status-delivered {
        background: #e8f5e9;
        color: #2e7d32;
    }

    .status-pending {
        background: #fff3e0;
        color: #ef6c00;
    }
    
    .status-cancelled {
        background: #ffebee;
        color: #c62828;
    }

    .order-total {
        font-size: 22px;
        font-weight: bold;
        color: #ff6b00;
    }

    .btn-reorder {
        padding: 8px 16px;
        background: #ff6b00;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 14px;
        font-weight: bold;
        transition: 0.3s;
        display: inline-block;
        margin-top: 10px;
    }

    .btn-reorder:hover {
        background: #e65c00;
    }

    .empty-state {
        text-align: center;
        padding: 60px 20px;
        background: white;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }
    
    .empty-state h3 {
        color: #333;
        margin-bottom: 10px;
    }
    
    .empty-state p {
        color: #666;
        margin-bottom: 20px;
    }

    footer {
        background: #222;
        color: white;
        text-align: center;
        padding: 18px;
    }
</style>
</head>
<body>

<nav>
    <a href="RestaurantServlet" class="logo">
        <img src="${pageContext.request.contextPath}/images/cravix_logo.png" alt="Cravix Logo">
    </a>
    <div class="nav-links">
        <a href="home">Home</a>
        <a href="ProfileServlet">Profile</a>
        <a href="ViewCartServlet">Cart</a>
        <a href="Logout">Logout</a>
    </div>
</nav>

<div class="container">
    <div class="heading">
        <h2>My Orders</h2>
    </div>

    <% 
        List<Order> orderList = (List<Order>)request.getAttribute("orderList");
        if(orderList != null && !orderList.isEmpty()) {
            for(Order order : orderList) {
    %>
    
    <div class="order-card">
        <div class="order-info">
            <h3>Order #<%= order.getOrderId() %></h3>
            <p><strong>Date:</strong> <%= order.getOrderDate() %></p>
            <p><strong>Payment:</strong> <%= order.getPaymentMode() %></p>
            <p><strong>Address:</strong> <%= order.getDeliveryAddress() != null ? order.getDeliveryAddress() : "Standard Address" %></p>
        </div>
        
        <div class="order-status">
            <% String status = order.getStatus();
               String badgeClass = "status-pending";
               if("Delivered".equalsIgnoreCase(status)) badgeClass = "status-delivered";
               else if("Cancelled".equalsIgnoreCase(status)) badgeClass = "status-cancelled";
            %>
            <div class="status-badge <%= badgeClass %>">
                <%= status != null ? status : "Pending" %>
            </div>
            <div class="order-total">
                ₹ <%= String.format("%.2f", order.getTotalAmount()) %>
            </div>
            <a href="RestaurantServlet" class="btn-reorder">Order Again</a>
        </div>
    </div>
    <% 
            }
        } else {
    %>
    <div class="empty-state">
        <h3 style="font-size: 24px;">No Orders Yet 🍽️</h3>
        <p>Looks like you haven't placed an order with Cravix yet.</p>
        <a href="RestaurantServlet" class="btn-reorder" style="padding: 12px 24px; font-size: 16px;">Browse Restaurants</a>
    </div>
    <% } %>
</div>

<footer>
    © 2026 Cravix | Food Delivery Application
</footer>

</body>
</html>
