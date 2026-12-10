<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="customerLogin.aspx.cs" Inherits="bankmgmt.customerLogin" %>



<!DOCTYPE html>
<html>
<head runat="server">
    <title>Customer Login - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet" />

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
          rel="stylesheet" />

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg,#dceaff,#eef5ff,#c8ddff);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: Arial,sans-serif;
            padding: 25px;
        }

        .login-container {
            width: 100%;
            max-width: 1250px;
            min-height: 650px;
            background: white;
            border-radius: 25px;
            overflow: hidden;
            display: grid;
            grid-template-columns: 1fr 1fr;
            box-shadow: 0 20px 60px #2454a333;
        }

        .left-panel {
            background: linear-gradient(145deg,#092b66,#0757b9);
            color: white;
            padding: 55px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .brand {
            font-size: 35px;
            font-weight: bold;
        }

        .brand i {
            margin-right: 12px;
            color: #c9e0ff;
        }

        .tagline {
            font-style: italic;
            color: #d5e5ff;
        }

        .left-panel h1 {
            font-size: 43px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .features {
            margin-top: 45px;
        }

        .features div {
            margin: 24px 0;
            font-size: 17px;
        }

        .features i {
            width: 40px;
            font-size: 22px;
            margin-right: 12px;
        }

        .security {
            font-size: 17px;
            font-style: italic;
        }

        .right-panel {
            padding: 55px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .user-icon {
            text-align: center;
            font-size: 75px;
            color: #0757c9;
            margin-bottom: 15px;
        }

        .right-panel h2 {
            text-align: center;
            font-size: 36px;
            font-weight: bold;
            color: #102344;
        }

        .subtitle {
            text-align: center;
            color: #65748b;
            margin-bottom: 35px;
        }

        .input-group-custom {
            position: relative;
            margin-bottom: 20px;
        }

        .input-group-custom i {
            position: absolute;
            left: 20px;
            top: 19px;
            color: #18365e;
            font-size: 20px;
            z-index: 2;
        }

        .input-group-custom input {
            width: 100%;
            height: 62px;
            padding: 12px 48px;
            border: 1.5px solid #c7d3e5;
            border-radius: 13px;
            outline: none;
            font-size: 17px;
        }

        .input-group-custom input:focus {
            border-color: #0757c9;
            box-shadow: 0 0 0 3px #0757c91a;
        }

        .login-btn {
            width: 100%;
            height: 60px;
            border: none;
            border-radius: 13px;
            background: #0757c9;
            color: white;
            font-size: 19px;
            font-weight: bold;
            margin-top: 10px;
            transition: .3s;
        }

        .login-btn:hover {
            background: #063d91;
        }

        .divider {
            text-align: center;
            margin: 25px 0;
            color: #718096;
        }

        .register-link {
            display: block;
            text-align: center;
            padding: 17px;
            border: 1px solid #d4deed;
            border-radius: 12px;
            text-decoration: none;
            color: #142b4e;
            background: #f7faff;
        }

        .register-link a {
            color: #0757c9;
            font-weight: bold;
            text-decoration: none;
        }

        .forgot {
            text-align: center;
            margin-top: 25px;
        }

        .forgot a {
            color: #0757c9;
            text-decoration: none;
        }

        .message {
            display: block;
            text-align: center;
            margin-top: 15px;
        }

        @media(max-width:850px) {
            .login-container {
                grid-template-columns: 1fr;
            }

            .left-panel {
                padding: 35px;
            }

            .right-panel {
                padding: 35px;
            }

            .left-panel h1 {
                font-size: 32px;
            }
        }

        @media(max-width:480px) {
            body { padding: 10px; }
            .left-panel, .right-panel { padding: 25px; }
            .right-panel h2 { font-size: 28px; }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="login-container">

    <!-- Left Side -->
    <div class="left-panel">

        <div>
            <div class="brand">
                <i class="fa-solid fa-building-columns"></i> NovaBank
            </div>
            <div class="tagline">Your Trust, Our Priority</div>
        </div>

        <div>
            <h1>Welcome Back!</h1>
            <h4>Login to Access<br />Your Banking Services</h4>

            <div class="features">
                <div><i class="fa-solid fa-shield-halved"></i> Check Your Balance</div>
                <div><i class="fa-solid fa-clock-rotate-left"></i> View Transactions</div>
                <div><i class="fa-solid fa-wallet"></i> Manage Your Account</div>
                <div><i class="fa-solid fa-headset"></i> Get Support 24/7</div>
            </div>
        </div>

        <div class="security">Safe • Secure • Reliable</div>

    </div>

    <!-- Right Side -->
    <div class="right-panel">

        <div class="user-icon">
            <i class="fa-solid fa-user-group"></i>
        </div>

        <h2>Customer Login</h2>

        <p class="subtitle">Enter your credentials to continue</p>

        <div class="input-group-custom">
            <i class="fa-solid fa-user"></i>

            <asp:TextBox ID="txtUsername" runat="server"
                placeholder="Username / Customer ID"
                MaxLength="50" />
        </div>

        <div class="input-group-custom">
            <i class="fa-solid fa-lock"></i>

            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"
                placeholder="Password"
                MaxLength="100" />
        </div>

        

        <asp:Label ID="lbluser" runat="server"></asp:Label>

        <div class="divider">
            <asp:Button ID="btnclogin" runat="server" OnClick="btnclogin_Click" Text="Customer Login" />
            OR</div>

        <div class="register-link">
            New Customer?
            <a href="OpenAccount.aspx">
            Register Here</a></div>

        <div class="forgot">
            <a href="ForgotPassword.aspx">
                <i class="fa-solid fa-lock"></i> Forgot Password?
            </a>
        </div>

    </div>

</div>

</form>
</body>
</html>

