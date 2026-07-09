<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.CartItem"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cravix | My Cart</title>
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
}


/* ================= NAVBAR ================= */

nav{
    width:100%;
    height:90px;
    background:#ffffff;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 60px;
    box-shadow:0 2px 12px rgba(0,0,0,0.08);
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
    display:block;
}

.nav-links{
    display:flex;
    align-items:center;
    list-style:none;
    gap:35px;
    margin:0;
    padding:0;
}

.nav-links li{
    margin:0;
}

.nav-links a{
    text-decoration:none;
    color:#222;
    font-size:18px;
    font-weight:600;
    transition:0.3s;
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
    transition:0.3s;
}

.nav-links a:hover::after{
    width:100%;
}
/* Container */
.container {
    width: 90%;
    max-width: 1000px;
    margin: 40px auto;
}

/* Heading */
.heading {
    text-align: center;
    margin-bottom: 30px;
}

.heading h2 {
    color: #333;
    font-size: 34px;
}

.heading p {
    color: #666;
    margin-top: 5px;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    box-shadow: 0 5px 15px rgba(0,0,0,.10);
    border-radius: 10px;
    overflow: hidden;
}

table th {
    background: #ff6b00;
    color: white;
    padding: 15px;
    font-size: 16px;
    text-align: left;
}

table td {
    padding: 15px;
    vertical-align: middle;
    border-bottom: 1px solid #ddd;
}

.item-cell {
    display: flex;
    align-items: center;
    gap: 15px;
}

.item-cell img {
    width: 80px;
    height: 80px;
    object-fit: cover;
    border-radius: 8px;
}

.item-info h4 {
    color: #333;
    margin-bottom: 5px;
}

.item-info p {
    color: #ff6b00;
    font-weight: bold;
}

/* Quantity Buttons */
.qty-controls {
    display: flex;
    align-items: center;
    gap: 10px;
}

.qty-btn {
    text-decoration: none;
    background: #f0f0f0;
    color: #333;
    width: 30px;
    height: 30px;
    display: flex;
    justify-content: center;
    align-items: center;
    border-radius: 5px;
    font-weight: bold;
}

.qty-btn:hover {
    background: #e0e0e0;
}

/* Remove Button */
.remove {
    background: #ffebee;
    color: #c62828;
    text-decoration: none;
    padding: 8px 12px;
    border-radius: 6px;
    font-size: 14px;
    font-weight: 600;
}

.remove:hover {
    background: #ffcdd2;
}

/* Summary Section */
.cart-summary {
    margin-top: 30px;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0,0,0,.10);
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.total-amt {
    font-size: 24px;
    color: #333;
}

.total-amt span {
    color: #ff6b00;
    font-weight: bold;
}

.btn-checkout {
    background: #ff6b00;
    color: white;
    text-decoration: none;
    padding: 12px 30px;
    border-radius: 8px;
    font-size: 18px;
    font-weight: bold;
    transition: 0.3s;
}

.btn-checkout:hover {
    background: #e65c00;
}

/* Empty */
.empty {
    text-align: center;
    font-size: 24px;
    color: #666;
    margin-top: 60px;
}

.empty a {
    display: inline-block;
    margin-top: 15px;
    color: #ff6b00;
    font-weight: bold;
    text-decoration: none;
}

/* Footer */
footer {
    margin-top: 60px;
    background: #222;
    color: white;
    text-align: center;
    padding: 18px;
}

</style>

</head>

<body>

<nav>

    <div class="logo">
        <a href="RestaurantServlet">
            <img src="${pageContext.request.contextPath}/images/cravix_logo.png"
                 alt="Cravix Logo">
        </a>
    </div>

    <ul class="nav-links">

        <li><a href="RestaurantServlet">Home</a></li>

        <li><a href="collections">Collections</a></li>

        <li><a href="OrderHistoryServlet">Orders</a></li>

        <li><a href="ProfileServlet">Profile</a></li>

        <li><a href="ViewCartServlet">Cart</a></li>

        <li><a href="Logout">Logout</a></li>

    </ul>

</nav>

<div class="container">

    <div class="heading">
        <h2>My Cart</h2>
        <p>Review your selected food items before checkout</p>
    </div>

    <%
    List<CartItem> cartItems = (List<CartItem>)request.getAttribute("cartItems");
    Double cartTotal = (Double)request.getAttribute("cartTotal");

    if(cartItems != null && !cartItems.isEmpty()) {
    %>

    <table>
        <tr>
            <th>Product</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Subtotal</th>
            <th>Action</th>
        </tr>

        <% for(CartItem item : cartItems) { %>
        <tr>
            <td>
                <div class="item-cell">
                    <img src="<%=item.getImagePath()%>" alt="<%=item.getItemName()%>">
                    <div class="item-info">
                        <h4><%=item.getItemName()%></h4>
                    </div>
                </div>
            </td>
            
            <td>₹ <%=String.format("%.2f", item.getPrice())%></td>
            
            <td>
                <div class="qty-controls">
                    <a class="qty-btn" href="UpdateCartServlet?cartId=<%=item.getCartId()%>&action=decrease">-</a>
                    <b><%=item.getQuantity()%></b>
                    <a class="qty-btn" href="UpdateCartServlet?cartId=<%=item.getCartId()%>&action=increase">+</a>
                </div>
            </td>
            
            <td style="font-weight: bold; color: #333;">
                ₹ <%=String.format("%.2f", item.getSubTotal())%>
            </td>
            
            <td>
                <a class="remove" href="RemoveCartServlet?cartId=<%=item.getCartId()%>">Remove</a>
            </td>
        </tr>
        <% } %>
    </table>

    <div class="cart-summary">
        <div class="total-amt">
            Total Amount: <span>₹ <%=String.format("%.2f", cartTotal)%></span>
        </div>
        <a href="CheckoutServlet" class="btn-checkout">Proceed to Checkout →</a>
    </div>

    <% } else { %>

    <div class="empty">
        🛒 Your Cart is Empty <br>
        <a href="RestaurantServlet">Browse Restaurants</a>
    </div>

    <% } %>
    

</div>


<footer>
    © 2026 Cravix | Food Delivery Application
</footer>

</body>
</html>
