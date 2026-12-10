<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="bankmgmt.login" %>




<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>NovaBank | Admin Login</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
        rel="stylesheet" />

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #111a32, #252052, #40318a);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .login-container {
            width: 100%;
            max-width: 1000px;
            min-height: 570px;
            display: flex;
            background: white;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 25px 70px rgba(0,0,0,.3);
        }

        /* Left Side */

        .left-panel {
            width: 48%;
            background: linear-gradient(145deg, #5142c5, #8873f2);
            padding: 55px 45px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            overflow: hidden;
        }

        .logo {
            font-size: 27px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .logo span {
            color: #d7ccff;
        }

        .left-content {
            position: relative;
            z-index: 1;
        }

        .left-content h1 {
            font-size: 34px;
            line-height: 1.4;
            margin-bottom: 20px;
        }

        .left-content p {
            font-size: 14px;
            line-height: 1.9;
            color: #e4deff;
        }

        .bank-icon {
            font-size: 100px;
            text-align: center;
            margin: 25px 0;
            opacity: .9;
        }

        .left-footer {
            font-size: 11px;
            color: #ded8ff;
        }

        .circle {
            position: absolute;
            width: 280px;
            height: 280px;
            border: 1px solid rgba(255,255,255,.15);
            border-radius: 50%;
            right: -120px;
            top: 100px;
        }

        .circle2 {
            position: absolute;
            width: 200px;
            height: 200px;
            border: 1px solid rgba(255,255,255,.15);
            border-radius: 50%;
            right: -80px;
            top: 140px;
        }

        /* Right Side */

        .right-panel {
            width: 52%;
            padding: 65px 60px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .welcome {
            color: #7464dc;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 2px;
            margin-bottom: 13px;
        }

        .right-panel h2 {
            font-size: 30px;
            color: #202943;
            margin-bottom: 10px;
        }

        .subtitle {
            font-size: 13px;
            color: #8991a5;
            margin-bottom: 35px;
        }

        .field {
            margin-bottom: 23px;
        }

        .field label {
            display: block;
            color: #3d4760;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .field input {
            width: 100%;
            height: 48px;
            border: 1px solid #e2e5ee;
            border-radius: 9px;
            padding: 0 15px;
            font-size: 13px;
            outline: none;
            transition: .3s;
            font-family: inherit;
        }

        .field input:focus {
            border-color: #7865e8;
            box-shadow: 0 0 0 3px #7865e81b;
        }

        .login-btn {
            width: 100%;
            height: 49px;
            background: linear-gradient(100deg, #5c4bcc, #8974ef);
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: .3s;
            margin-top: 8px;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px #7562db45;
        }

        .message {
            display: block;
            margin-top: 15px;
            font-size: 12px;
            text-align: center;
            color: #dc3545;
        }

        .security {
            text-align: center;
            font-size: 11px;
            color: #929bad;
            margin-top: 30px;
        }

        @media(max-width:700px) {

            .login-container {
                max-width: 420px;
            }

            .left-panel {
                display: none;
            }

            .right-panel {
                width: 100%;
                padding: 45px 28px;
            }

        }

    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="login-container">

        <!-- Left Panel -->

        <div class="left-panel">

            <div class="circle"></div>
            <div class="circle2"></div>

            <div class="logo">
                NOVA<span>BANK.</span>
            </div>

            <div class="left-content">

                <h1>
                    Banking Made
                    Simple & Secure.
                </h1>

                <div class="bank-icon">🏦</div>

                <p>
                    Manage customers, accounts and
                    transactions with a smarter banking
                    management experience.
                </p>

            </div>

            <div class="left-footer">
                © 2026 NovaBank. All Rights Reserved.
            </div>

        </div>

        <!-- Right Panel -->

        <div class="right-panel">

            <div class="welcome">
                ADMINISTRATOR PORTAL
            </div>

            <h2>Welcome Back!</h2>

            <p class="subtitle">
                Please login to your admin account.
            </p>

            <div class="field">

                <label>USERNAME</label>

                <asp:TextBox ID="txtUsername"
                    runat="server"
                    placeholder="Enter your username">
                </asp:TextBox>

            </div>

            <div class="field">

                <label>PASSWORD</label>

                <asp:TextBox ID="txtPassword"
                    runat="server"
                    TextMode="Password"
                    placeholder="Enter your password">
                </asp:TextBox>

            </div>

           
            <asp:Label ID="lblMessage"
                runat="server"
                CssClass="message">
            </asp:Label>

            <asp:Button ID="btnlogin" runat="server" OnClick="btnlogin_Click" Text="login" />

            <div class="security">
                🔒 &nbsp; Secure Admin Access
            </div>

        </div>

    </div>

</form>

</body>
</html>

