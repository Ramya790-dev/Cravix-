<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.tap.model.User"%>

<%
User loggedUser = (User)session.getAttribute("loggedUser");

if(loggedUser==null){
    response.sendRedirect("login.jsp");
    return;
}

String name = loggedUser.getName();
String initial = String.valueOf(name.charAt(0)).toUpperCase();
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Cravix | My Profile</title>

<link rel="icon"
type="image/png"
href="${pageContext.request.contextPath}/images/cravix_logo.png">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
rel="stylesheet">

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

/*================ NAVBAR =================*/

nav{

width:100%;

height:85px;

background:#fff;

display:flex;

justify-content:space-between;

align-items:center;

padding:0 60px;

box-shadow:0 3px 12px rgba(0,0,0,.08);

position:sticky;

top:0;

z-index:1000;

}

.logo img{

height:65px;

}

.nav-links{

display:flex;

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

transition:.3s;

}

.nav-links a:hover::after{

width:100%;

}

/*================ PAGE =================*/

.container{
    width:100%;
    padding:25px 20px;
    display:flex;
    justify-content:center;
}

.profile-card{
    width:650px;
    background:#fff;
    padding:28px;
    border-radius:18px;
    box-shadow:0 10px 25px rgba(0,0,0,.10);
}
/*================ HEADER =================*/

.profile-header{

text-align:center;

margin-bottom:20px;

}

.profile-avatar{

width:90px;

height:30px;

margin:auto;

border-radius:50%;

background:#ff6b00;

display:flex;

justify-content:center;

align-items:center;

font-size:42px;

font-weight:bold;

color:white;

margin-bottom:15px;

}

.profile-header h2{

margin-top:8px;
font-size:16px;
color:#222;

}

.profile-header p{

color:#777;

margin-top:5px;

font-size:15px;

}

/*================ FORM =================*/

.form-group{

margin-bottom:15px;

}

.form-group label{

display:block;

font-weight:600;

margin-bottom:8px;

color:#333;

}

input[type=text],
input[type=email],
textarea{

width:100%;

padding:12px 14px;
border-radius:10px;

border:1px solid #ddd;

font-size:16px;

outline:none;

transition:.3s;

}

textarea{

resize:none;

}

input:focus,
textarea:focus{

border-color:#ff6b00;

box-shadow:0 0 8px rgba(255,107,0,.15);

}

input[readonly]{

background:#f1f1f1;

cursor:not-allowed;

}

.btn{
    width:100%;
    padding:10px;
    border:none;
    border-radius:12px;
    background:#ff6b00;
    color:#fff;
    font-size:15px;
    font-weight:600;
    cursor:pointer;
    transition:.3s;
}

.btn:hover{
    background:#e65c00;
    transform:translateY(-2px);
}

.action-links{

text-align:center;

margin-top:20px;

}

.action-links a{

text-decoration:none;

color:#ff6b00;

font-weight:600;

}

.action-links a:hover{

text-decoration:underline;

}

/*================ REWARD CARD =================*/
.profile-coins{
    margin-top:10px;
    padding:15px 15px;
    border-radius:16px;
    background:linear-gradient(135deg,#ff6b00,#ff8c42);
    color:#fff;
    text-align:center;
    box-shadow:0 8px 20px rgba(0,0,0,.15);
}

.profile-coins h2{
    font-size:15px;
    margin-bottom:8px;
}

.coin-count{
    font-size:15px;
    font-weight:700;
    line-height:1;
    margin:8px 0;
}

.profile-coins p{
    font-size:15px;
    margin:5px 0;
    line-height:1.4;
}
.reward-box{
    margin-top:12px;
    padding:12px;
    border-radius:10px;
    background:rgba(255,255,255,.18);
}

.reward-box h3{
    font-size:18px;
    margin-bottom:5px;
}

.reward-box p{
    font-size:14px;
    margin:0;
}
/*================ FOOTER =================*/

footer{

    margin-top:60px;

    background:#222;

    color:white;

    padding:40px 20px;

    text-align:center;
}

.footer-container{

    max-width:1000px;

    margin:auto;
}

.footer-container h2{

    color:#ff6b00;

    margin-bottom:10px;

    font-size:32px;
}

.footer-container p{

    color:#ddd;

    margin:10px 0;

    font-size:16px;
}

.footer-links{

    margin-top:20px;

    display:flex;

    justify-content:center;

    gap:30px;

    flex-wrap:wrap;
}

.footer-links a{

    color:white;

    text-decoration:none;

    transition:.3s;

    font-weight:500;
}

.footer-links a:hover{

    color:#ff6b00;
}


</style>

</head>

<body>

<nav>

<div class="logo">

<a href="RestaurantServlet">

<img src="${pageContext.request.contextPath}/images/cravix_logo.png">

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

<div class="profile-card">

<div class="profile-header">

<div class="profile-avatar">

<%=initial%>

</div>

<h2><%=name%></h2>

<p>Manage your Cravix account</p>

</div>
<form action="UpdateProfileServlet" method="post">

    <div class="form-group">

        <label>Full Name</label>

        <input type="text"
               name="name"
               value="<%=loggedUser.getName()%>"
               required>

    </div>


    <div class="form-group">

        <label>Email Address</label>

        <input type="email"
               name="email"
               value="<%=loggedUser.getEmail()%>"
               readonly>

    </div>


    <div class="form-group">

        <label>Phone Number</label>

        <input type="text"
               name="phone"
               value="<%=loggedUser.getPhone()==null?"":loggedUser.getPhone()%>"
               placeholder="Enter phone number">

    </div>


    <div class="form-group">

        <label>Delivery Address</label>

        <textarea
            name="address"
            rows="4"
            placeholder="Enter delivery address"><%=loggedUser.getAddress()==null?"":loggedUser.getAddress()%></textarea>

    </div>


    <button class="btn" type="submit">

        Update Profile

    </button>

</form>



<div class="action-links">

    <a href="OrderHistoryServlet">

        View Order History

    </a>

</div>



<div class="profile-coins">

    <h2>

        🪙 Cravix Rewards

    </h2>

    <h1>

        <%=loggedUser.getCoins()%>

    </h1>

    <p>

        Available Cravix Coins

    </p>

    <br>

    <p>

        🎁 Earn rewards every time you order food.

    </p>

    <p>

        Collect <b>100 Coins</b> and redeem
        <b>₹50 OFF</b> during checkout.

    </p>

    <br>

    <div style="background:rgba(255,255,255,.2);
                padding:15px;
                border-radius:12px;">

        <h3>

            Next Reward

        </h3>

        <p>

            <%=Math.max(0,100-loggedUser.getCoins())%>

            more coins to unlock ₹50 OFF

        </p>

    </div>

</div>

</div>

</div>

<footer>

    <div class="footer-container">

        <h2>Cravix</h2>

        <p>
            Fresh Food • Fast Delivery • Amazing Rewards
        </p>

        <div class="footer-links">

            <a href="RestaurantServlet">Home</a>

            <a href="CollectionServlet">Collections</a>

            <a href="OrderHistoryServlet">Orders</a>

            <a href="ProfileServlet">Profile</a>

        </div>

        <hr style="margin:20px 0;
                   border:0;
                   border-top:1px solid rgba(255,255,255,.2);">

        <p>

            © 2026 Cravix | Food Delivery Application

        </p>

    </div>

</footer>

</body>

</html>