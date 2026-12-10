<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="landingNova.aspx.cs" Inherits="bankmgmt.landingNova" %>


<!DOCTYPE html>
<html>
<head runat="server">
    <title>Nova Bank | Banking Made Simple</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />

    <style>
        * {
           
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background: #fff;
            color: #252525;
        }

        /* Top Header */
        .top-header {
            background: #741632;
            color: white;
            padding: 9px 6%;
            text-align: right;
            font-size: 13px;
        }

        .top-header a {
            color: white;
            text-decoration: none;
            margin-left: 22px;
        }

        /* Navbar */
        .navbar {
            padding: 17px 6%;
            background: white;
            box-shadow: 0 3px 15px rgba(0,0,0,0.06);
        }

        .navbar-brand {
            font-size: 27px;
            font-weight: 800;
            color: #8c1739 !important;
            letter-spacing: 1px;
        }

        .navbar-brand i {
            margin-right: 7px;
        }

        .nav-link {
            color: #333 !important;
            font-weight: 600;
            font-size: 14px;
            margin: 0 9px;
        }

        .nav-link:hover {
            color: #8c1739 !important;
        }

        .login-btn {
            background: #8c1739;
            color: white;
            padding: 11px 24px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
        }

        .login-btn:hover {
            background: #641127;
            color: white;
        }

        /* Hero */
        .hero {
            min-height: 530px;
            display: flex;
            align-items: center;
            background:
            linear-gradient(90deg, rgba(39,0,17,.88), rgba(70,0,30,.48)),
            url('https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=1600')
            center/cover no-repeat;
            color: white;
            padding: 70px 8%;
        }

        .hero-content {
            max-width: 650px;
        }

        .hero-tag {
            display: inline-block;
            background: rgba(255,255,255,.15);
            padding: 9px 18px;
            border-radius: 30px;
            font-size: 13px;
            margin-bottom: 22px;
        }

        .hero h1 {
            font-size: 52px;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 17px;
            line-height: 1.8;
            color: #f2e9ed;
            margin-bottom: 30px;
        }

        .hero-btn {
            background: #fff;
            color: #8c1739;
            padding: 14px 28px;
            display: inline-block;
            text-decoration: none;
            border-radius: 5px;
            font-weight: 700;
            margin-right: 12px;
        }

        .hero-btn:hover {
            background: #f1dce4;
            color: #741632;
        }

        .hero-btn-outline {
            border: 1px solid white;
            color: white;
            background: transparent;
        }

        .hero-btn-outline:hover {
            background: white;
        }

        /* Quick Services */
        .quick-services {
            margin-top: -45px;
            position: relative;
            z-index: 2;
            padding: 0 7%;
        }

        .service-box {
            background: white;
            padding: 25px 12px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 5px 25px rgba(0,0,0,.09);
            height: 100%;
            transition: .3s;
        }

        .service-box:hover {
            transform: translateY(-7px);
        }

        .service-box i {
            font-size: 29px;
            color: #8c1739;
            margin-bottom: 13px;
        }

        .service-box h6 {
            font-weight: 700;
            font-size: 14px;
        }

        a.service-box {
            display: block;
            color: inherit;
            text-decoration: none;
        }

        /* Section */
        .section {
            padding: 85px 7%;
        }

        .section-title {
            text-align: center;
            margin-bottom: 45px;
        }

        .section-title h2 {
            font-size: 34px;
            font-weight: 800;
            color: #29202a;
        }

        .section-title p {
            color: #777;
            margin-top: 10px;
        }

        /* Banking Cards */
        .bank-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 22px rgba(0,0,0,.08);
            height: 100%;
            transition: .3s;
        }

        .bank-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 30px rgba(0,0,0,.13);
        }

        .bank-card img {
            width: 100%;
            height: 205px;
            object-fit: cover;
        }

        .bank-card-body {
            padding: 25px;
        }

        .bank-card-body i {
            color: #8c1739;
            font-size: 25px;
            margin-bottom: 15px;
        }

        .bank-card-body h5 {
            font-weight: 700;
        }

        .bank-card-body p {
            color: #777;
            font-size: 14px;
            line-height: 1.7;
        }

        .learn-more {
            color: #8c1739;
            font-weight: 700;
            text-decoration: none;
        }

        /* Promotion */
        .promo {
            background: #f7edf1;
            padding: 65px 8%;
        }

        .promo h2 {
            color: #741632;
            font-weight: 800;
            font-size: 36px;
        }

        .promo p {
            color: #666;
            line-height: 1.8;
        }

        .promo img {
            width: 100%;
            border-radius: 12px;
        }

        /* Footer */
        footer {
            background: #24141c;
            color: white;
            padding: 60px 7% 20px;
        }

        footer h5 {
            font-weight: 700;
            margin-bottom: 22px;
        }

        footer a {
            display: block;
            color: #c9bbc1;
            text-decoration: none;
            margin-bottom: 12px;
            font-size: 14px;
        }

        footer a:hover {
            color: white;
        }

        .footer-bottom {
            border-top: 1px solid #51414a;
            margin-top: 35px;
            padding-top: 20px;
            text-align: center;
            color: #c9bbc1;
            font-size: 13px;
        }

        @media(max-width: 768px) {
            .hero {
                min-height: 470px;
                padding: 55px 7%;
            }

            .hero h1 {
                font-size: 36px;
            }

            .section {
                padding: 60px 6%;
            }

            .top-header {
                text-align: center;
            }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <!-- Top Header -->
    <div class="top-header">
        <a href="Help.aspx"><i class="fas fa-phone"></i> 1800-000-1234</a>
        <a href="BranchLocator.aspx"><i class="fas fa-location-dot"></i> Branch Locator</a>
        <a href="Help.aspx"><i class="fas fa-question-circle"></i> Help</a>
    </div>

    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <a class="navbar-brand" href="Default.aspx">
            <i class="fas fa-building-columns"></i>NOVA BANK
        </a>

        <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse" data-bs-target="#mainNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav ms-auto align-items-lg-center">
                <li class="nav-item"><a class="nav-link" href="Default.aspx">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#services">Personal Banking</a></li>
                
<li class="nav-item dropdown">
    <a class="nav-link dropdown-toggle"
       href="#"
       id="loansDropdown"
       role="button"
       data-bs-toggle="dropdown"
       aria-expanded="false">
      Loans
    </a>

    <ul class="dropdown-menu">
        <li>
            <a class="dropdown-item" href="HomeLoan.aspx">
                <i class="fas fa-piggy-bank me-2"></i>
                Home Loan
            </a>
        </li>

        <li>
            <a class="dropdown-item" href="educationLoan.aspx">
                <i class="fas fa-building-columns me-2"></i>
                education Loan
            </a>
        </li>
    </ul>
</li>

              <li class="nav-item dropdown">
    <a class="nav-link dropdown-toggle"
       href="#"
       id="accountsDropdown"
       role="button"
       data-bs-toggle="dropdown"
       aria-expanded="false">
        Accounts
    </a>

    <ul class="dropdown-menu">
        <li>
            <a class="dropdown-item" href="SavingsAccount.aspx">
                <i class="fas fa-piggy-bank me-2"></i>
                Savings Account
            </a>
        </li>

        <li>
            <a class="dropdown-item" href="CurrentAccount.aspx">
                <i class="fas fa-building-columns me-2"></i>
                Current Account
            </a>
        </li>
    </ul>
</li>

          
                <li class="nav-item"><a class="nav-link" href="#about">About Us</a></li>
                <li class="nav-item ms-lg-3 mt-3 mt-lg-0">
                    <a href="customerLogin.aspx" class="login-btn">
                        <i class="fas fa-user"></i> Customer Login
                    </a>
                </li>
            </ul>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <span class="hero-tag">
               
            </span>

            <h1>Your Dreams.<br />Our Banking.</h1>

            <a href="OpenAccount.aspx" class="hero-btn">
                Open An Account <i class="fas fa-arrow-right"></i>
            </a>

            <a href="customerLogin.aspx" class="hero-btn hero-btn-outline">
                Login Now
            </a>
        </div>
    </section>

    <!-- Quick Services -->
    <div class="quick-services" id="services">
        <div class="row g-3">

            <div class="col-6 col-md-3">
                <div class="service-box">
                    <i class="fas fa-wallet"></i>
                    <h6>Balance Enquiry</h6>
                </div>
            </div>

            <div class="col-6 col-md-3">
                <a class="service-box" href="Transfer.aspx">
                    <i class="fas fa-money-bill-transfer"></i>
                    <h6>Fund Transfer</h6>
                </a>
            </div>

            <div class="col-6 col-md-3">
                <div class="service-box">
                    <i class="fas fa-credit-card"></i>
                    <h6>Debit Cards</h6>
                </div>
            </div>

            <div class="col-6 col-md-3">
                <div class="service-box">
                    <i class="fas fa-headset"></i>
                    <h6>Customer Support</h6>
                </div>
            </div>

        </div>
    </div>

    

   

    <!-- Footer -->
    <footer id="about">
        <div class="row g-4">

            <div class="col-md-4">
                <h5><i class="fas fa-building-columns"></i> NOVA BANK</h5>
                <p style="color:#c9bbc1;line-height:1.8;">
                    Your trusted banking partner. Making banking
                    simple, secure and accessible for everyone.
                </p>

                <div class="d-flex gap-3">
                    <a href="#"><i class="fab fa-facebook fa-lg"></i></a>
                    <a href="#"><i class="fab fa-instagram fa-lg"></i></a>
                    <a href="#"><i class="fab fa-linkedin fa-lg"></i></a>
                </div>
            </div>

            <div class="col-md-2">
                <h5>Quick Links</h5>
                <a href="Default.aspx">Home</a>
                <a href="#about">About Us</a>
                <a href="#services">Services</a>
                <a href="#accounts">Accounts</a>
            </div>

            <div class="col-md-3">
                <h5>Banking</h5>
                <a href="OpenAccount.aspx">Open Account</a>
                <a href="login.aspx">Admin Login</a>
                <a href="customerLogin.aspx">Customer Login</a>
                <a href="#loans">Loans</a>
                <a href="#services">Cards</a>
            </div>

            <div class="col-md-3">
                <h5>Contact Us</h5>
                <a href="Help.aspx"><i class="fas fa-phone"></i> 1800-000-1234</a>
                <a href="Help.aspx"><i class="fas fa-envelope"></i> support@novabank.com</a>
                <a href="BranchLocator.aspx"><i class="fas fa-location-dot"></i> India</a>
            </div>

        </div>

        <div class="footer-bottom">
            © 2026 Nova Bank. All Rights Reserved.
        </div>
    </footer>

</form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
