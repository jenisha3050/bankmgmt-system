<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="bankmgmt.MyProfile" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>NovaBank | My Profile</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: #f3f5fb;
            color: #202b45;
        }

        .layout {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */

        .sidebar {
            width: 245px;
            background: #172039;
            color: white;
            padding: 30px 20px;
            flex-shrink: 0;
        }

        .logo {
            font-size: 25px;
            font-weight: 800;
            margin-bottom: 48px;
        }

        .logo span {
            color: #9d8bff;
        }

        .menu-title {
            color: #8792ad;
            font-size: 11px;
            letter-spacing: 2px;
            margin: 25px 10px 15px;
        }

        .menu a {
            display: block;
            color: #b9c2d8;
            text-decoration: none;
            padding: 14px 15px;
            border-radius: 10px;
            margin-bottom: 8px;
            font-size: 14px;
            transition: .3s;
        }

        .menu a:hover,
        .menu a.active {
            background: linear-gradient(100deg, #6554d9, #8b70f5);
            color: white;
        }

        /* Main */

        .main {
            flex: 1;
            padding: 35px;
            min-width: 0;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .topbar h1 {
            font-size: 27px;
            font-weight: 800;
        }

        .topbar p {
            color: #8791a7;
            font-size: 13px;
            margin-top: 7px;
        }

        .user {
            background: white;
            padding: 12px 18px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 600;
        }

        /* Profile Banner */

        .profile-banner {
            background: linear-gradient(110deg, #5145cd, #9176f5);
            color: white;
            padding: 30px;
            border-radius: 18px;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 22px;
        }

        .avatar {
            width: 85px;
            height: 85px;
            background: #ffffff2b;
            border: 3px solid #ffffff70;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 35px;
        }

        .profile-banner h2 {
            font-size: 23px;
            margin-bottom: 8px;
        }

        .profile-banner p {
            font-size: 13px;
            color: #e4ddff;
        }

        /* Profile Card */

        .card {
            background: white;
            padding: 28px;
            border-radius: 17px;
            box-shadow: 0 5px 25px #2634540a;
            margin-bottom: 25px;
        }

        .card-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .card-heading h2 {
            font-size: 19px;
        }

        .tag {
            background: #eeebff;
            color: #6756d8;
            padding: 8px 13px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .detail {
            padding: 18px;
            background: #f8f9fd;
            border: 1px solid #edf0f6;
            border-radius: 11px;
        }

        .detail label {
            display: block;
            color: #8992a6;
            font-size: 11px;
            font-weight: 700;
            margin-bottom: 10px;
            letter-spacing: .5px;
        }

        .detail p {
            font-size: 14px;
            font-weight: 600;
            color: #27334c;
            overflow-wrap: anywhere;
        }

        .status {
            display: inline-block;
            background: #e4f8ef;
            color: #159765;
            padding: 6px 13px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        .footer {
            text-align: center;
            color: #9aa3b6;
            font-size: 11px;
            padding: 20px;
        }

        @media(max-width: 850px) {
            .sidebar {
                width: 190px;
            }

            .main {
                padding: 20px;
            }
        }

        @media(max-width: 600px) {
            .sidebar {
                display: none;
            }

            .main {
                padding: 16px;
            }

            .details-grid {
                grid-template-columns: 1fr;
            }

            .topbar h1 {
                font-size: 21px;
            }

            .user {
                display: none;
            }
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="layout">

    <!-- Sidebar -->

    <aside class="sidebar">

        <div class="logo">NOVA<span>BANK.</span></div>

        <div class="menu-title">MAIN MENU</div>

        <div class="menu">
            <a href="CustomerDashboard.aspx">▦ &nbsp; Dashboard</a>

            <a href="MyProfile.aspx" class="active">
                ♙ &nbsp; My Profile
            </a>

            <a href="MyAccount.aspx">▣ &nbsp; My Account</a>

            <a href="CustomerDeposit.aspx">↗ &nbsp; Deposit</a>

            <a href="CustomerWithdraw.aspx">↙ &nbsp; Withdraw</a>

            <a href="TransactionHistory.aspx">▤ &nbsp; Transactions</a>
        </div>

        <div class="menu-title">SETTINGS</div>

        <div class="menu">
            <a href="ChangePassword.aspx">⚙ &nbsp; Change Password</a>
            <a href="Logout.aspx">⇥ &nbsp; Logout</a>
        </div>

    </aside>

    <!-- Main Content -->

    <main class="main">

        <div class="topbar">

            <div>
                <h1>My Profile</h1>
                <p>View your personal information and profile details.</p>
            </div>

            <div class="user">
                ♙ &nbsp; My Account
            </div>

        </div>

        <!-- Profile Banner -->

        <div class="profile-banner">

            <div class="avatar">
                ♙
            </div>

            <div>
                <h2>Welcome, 
                <asp:Label ID="lblCustomerName" runat="server"></asp:Label>!</h2>
                <p>NovaBank Customer Profile</p>
            </div>

        </div>

        <!-- Personal Information -->

        <div class="card">

            <div class="card-heading">

                <h2>Personal Information</h2>

                <span class="tag">PERSONAL DETAILS</span>

            </div>

            <div class="details-grid">

                <div class="detail">
                    <label>CUSTOMER ID</label>
                    <p>
                        <asp:Label ID="lblId" runat="server"
                            Text="1001"></asp:Label>
                    </p>
                </div>

                <div class="detail">
                    <label>FULL NAME</label>
                    <p>
                        <asp:Label ID="lblName" runat="server"
                            Text="Customer Name"></asp:Label>
                    </p>
                </div>

                <div class="detail">
                    <label>PHONE NUMBER</label>
                    <p>
                        <asp:Label ID="lblPhone" runat="server"
                            Text="9876543210"></asp:Label>
                    </p>
                </div>

                <div class="detail">
                    <label>ADDRESS</label>
                    <p>
                        <asp:Label ID="lblAddress" runat="server"
                            Text="Surat, Gujarat"></asp:Label>
                    </p>
                </div>

                <div class="detail">
                    <label>ADHAAR NUMBER</label>
                    <p>
                        <asp:Label ID="lblAdhar" runat="server"
                            Text="XXXX XXXX 1234"></asp:Label>
                    </p>
                </div>

                <div class="detail">
                    <label>ACCOUNT STATUS</label>
                    <p>
                        <span class="status" id="statusBadge" runat="server">Active</span>
                    </p>
                </div>

            </div>

        </div>

        <div class="footer">
            © 2026 NovaBank Management System. All rights reserved.
        </div>

    </main>

</div>

</form>

</body>
</html>
