<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Cravix | Logged Out</title>
<link rel="icon"
      type="image/png"
      href="${pageContext.request.contextPath}/images/cravix_logo.png">



<meta http-equiv="refresh" content="4;url=login.html">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', 'Segoe UI', sans-serif;
    }

    body {
        min-height: 100vh;
        background: linear-gradient(135deg, #1a0a00 0%, #3d1a00 40%, #ff6b00 100%);
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        overflow: hidden;
        position: relative;
    }

    /* Animated background orbs */
    body::before,
    body::after {
        content: '';
        position: absolute;
        border-radius: 50%;
        filter: blur(80px);
        animation: float 6s ease-in-out infinite alternate;
    }

    body::before {
        width: 450px;
        height: 450px;
        background: rgba(255, 107, 0, 0.25);
        top: -100px;
        right: -100px;
    }

    body::after {
        width: 350px;
        height: 350px;
        background: rgba(255, 50, 0, 0.2);
        bottom: -80px;
        left: -80px;
        animation-delay: -3s;
    }

    @keyframes float {
        from { transform: translateY(0) scale(1); }
        to   { transform: translateY(30px) scale(1.05); }
    }

    /* Card */
    .card {
        background: rgba(255, 255, 255, 0.07);
        backdrop-filter: blur(20px);
        -webkit-backdrop-filter: blur(20px);
        border: 1px solid rgba(255, 255, 255, 0.15);
        border-radius: 28px;
        padding: 55px 60px;
        text-align: center;
        max-width: 480px;
        width: 90%;
        box-shadow:
            0 30px 60px rgba(0, 0, 0, 0.4),
            inset 0 1px 0 rgba(255,255,255,0.1);
        position: relative;
        z-index: 10;
        animation: slideUp 0.7s cubic-bezier(0.22, 1, 0.36, 1) both;
    }

    @keyframes slideUp {
        from { opacity: 0; transform: translateY(50px) scale(0.95); }
        to   { opacity: 1; transform: translateY(0)    scale(1);    }
    }

    /* Illustration */
    .illustration {
        width: 160px;
        height: 160px;
        object-fit: cover;
        border-radius: 50%;
        border: 4px solid rgba(255, 107, 0, 0.6);
        box-shadow: 0 0 40px rgba(255, 107, 0, 0.35);
        margin-bottom: 28px;
        animation: pulse 2.5s ease-in-out infinite;
    }

    @keyframes pulse {
        0%, 100% { box-shadow: 0 0 30px rgba(255,107,0,0.3); }
        50%       { box-shadow: 0 0 55px rgba(255,107,0,0.55); }
    }

    /* Brand */
    .brand {
        font-size: 15px;
        font-weight: 700;
        letter-spacing: 5px;
        text-transform: uppercase;
        color: #ff6b00;
        margin-bottom: 10px;
    }

    /* Title */
    h1 {
        font-size: 34px;
        font-weight: 800;
        color: #ffffff;
        line-height: 1.2;
        margin-bottom: 14px;
    }

    h1 span {
        background: linear-gradient(90deg, #ff6b00, #ffac60);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    /* Subtitle */
    .subtitle {
        font-size: 15px;
        color: rgba(255, 255, 255, 0.65);
        line-height: 1.7;
        margin-bottom: 32px;
    }

    /* Countdown */
    .countdown-bar-wrap {
        background: rgba(255, 255, 255, 0.1);
        border-radius: 50px;
        height: 6px;
        margin-bottom: 16px;
        overflow: hidden;
    }

    .countdown-bar {
        height: 100%;
        background: linear-gradient(90deg, #ff6b00, #ffac60);
        border-radius: 50px;
        animation: shrink 4s linear forwards;
    }

    @keyframes shrink {
        from { width: 100%; }
        to   { width: 0%; }
    }

    .redirect-text {
        font-size: 13px;
        color: rgba(255, 255, 255, 0.5);
        margin-bottom: 28px;
    }

    #counter {
        color: #ff6b00;
        font-weight: 700;
    }

    /* Buttons */
    .btn-group {
        display: flex;
        gap: 14px;
        justify-content: center;
        flex-wrap: wrap;
    }

    .btn {
        padding: 13px 28px;
        border-radius: 12px;
        font-size: 15px;
        font-weight: 600;
        text-decoration: none;
        transition: all 0.3s ease;
        cursor: pointer;
        border: none;
        display: inline-block;
    }

    .btn-primary {
        background: linear-gradient(135deg, #ff6b00, #e85a00);
        color: white;
        box-shadow: 0 6px 20px rgba(255, 107, 0, 0.4);
    }

    .btn-primary:hover {
        background: linear-gradient(135deg, #ff7d1a, #ff6b00);
        box-shadow: 0 8px 28px rgba(255, 107, 0, 0.55);
        transform: translateY(-2px);
    }

    .btn-secondary {
        background: rgba(255, 255, 255, 0.1);
        color: rgba(255, 255, 255, 0.85);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }

    .btn-secondary:hover {
        background: rgba(255, 255, 255, 0.18);
        border-color: rgba(255, 255, 255, 0.35);
        transform: translateY(-2px);
    }

    /* Food emoji row */
    .emoji-row {
        font-size: 22px;
        letter-spacing: 10px;
        margin-bottom: 22px;
        animation: bounce 1.5s ease infinite;
    }

    @keyframes bounce {
        0%, 100% { transform: translateY(0); }
        50%       { transform: translateY(-5px); }
    }
</style>
</head>

<body>

<div class="card">

<img class="illustration"
     src="${pageContext.request.contextPath}/images/logout_food.png"
     alt="Goodbye from Cravix">
    <div class="brand">Cravix</div>

    <h1>See you <span>soon!</span></h1>

    <p class="subtitle">
        You've been logged out successfully.<br>
        We can't wait to serve you again. 🍽️
    </p>

    <div class="emoji-row">🍕 🍔 🥘 🍜 🍰</div>

    <div class="countdown-bar-wrap">
        <div class="countdown-bar"></div>
    </div>

    
    <div class="btn-group">
        <a href="login.html" class="btn btn-primary">Login Again</a>
        <a href="register.html" class="btn btn-secondary">New Account</a>
    </div>

</div>


</body>
</html>