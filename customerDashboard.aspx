<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="customerDashboard.aspx.cs" Inherits="bankmgmt.customerDashboard" %>




<!DOCTYPE html>
<html>
<head runat="server">
    <title>Customer Dashboard - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet" />

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"
          rel="stylesheet" />

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f4f6fb;
            font-family: Arial, sans-serif;
            color: #17243b;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: #17243b;
            padding: 25px 18px;
            color: white;
        }

        .brand {
            font-size: 25px;
            font-weight: bold;
            margin-bottom: 42px;
        }

        .brand i {
            color: #a78bfa;
            margin-right: 10px;
        }

        .menu-title {
            color: #8794aa;
            font-size: 11px;
            margin: 25px 12px 12px;
            letter-spacing: 1px;
        }

        .sidebar a {
            display: block;
            color: #cbd5e1;
            text-decoration: none;
            padding: 13px 14px;
            border-radius: 9px;
            margin-bottom: 7px;
            font-size: 14px;
        }

        .sidebar a i {
            width: 25px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #354361;
            color: white;
        }

        .logout {
            color: #ff8585 !important;
            margin-top: 30px;
        }

        /* Main */
        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            gap: 15px;
        }

        .topbar h2 {
            font-size: 25px;
            font-weight: bold;
        }

        .profile {
            background: white;
            padding: 11px 17px;
            border-radius: 12px;
            box-shadow: 0 3px 15px #00000008;
        }

        /* Welcome */
        .welcome {
            background: linear-gradient(120deg, #5145cd, #8874f5);
            padding: 30px;
            border-radius: 18px;
            color: white;
            margin-bottom: 25px;
        }

        .welcome h3 {
            font-size: 25px;
            font-weight: bold;
        }

        .welcome p {
            color: #e8e5ff;
            margin-bottom: 0;
        }

        /* Balance Card */
        .balance-card {
            background: linear-gradient(120deg, #17243b, #344b70);
            color: white;
            padding: 25px;
            border-radius: 17px;
            height: 100%;
            box-shadow: 0 8px 25px #17243b20;
        }

        .balance-card h2 {
            font-size: 34px;
            font-weight: bold;
            margin: 15px 0;
        }

        .balance-card small {
            color: #bdc9dc;
        }

        .balance-card .account-number {
            margin-top: 25px;
            letter-spacing: 2px;
        }

        /* Summary */
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 22px;
            box-shadow: 0 4px 20px #00000006;
            height: 100%;
        }

        .stat-icon {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 19px;
            margin-bottom: 15px;
        }

        .green {
            background: #e4f8ed;
            color: #18a058;
        }

        .orange {
            background: #fff1df;
            color: #ed941f;
        }

        .blue {
            background: #e8f0ff;
            color: #3974e8;
        }

        .stat-card h6 {
            color: #8490a3;
            font-size: 13px;
        }

        .stat-card h3 {
            font-size: 23px;
            font-weight: bold;
        }

        /* Sections */
        .section-card {
            background: white;
            border-radius: 15px;
            padding: 23px;
            margin-top: 25px;
            box-shadow: 0 4px 20px #00000006;
        }

        .section-card h5 {
            font-weight: bold;
            margin-bottom: 20px;
        }

        .table th {
            background: #f7f8fc;
            color: #718096;
            font-size: 12px;
            padding: 14px;
        }

        .table td {
            padding: 14px;
            font-size: 13px;
            vertical-align: middle;
        }

        .account-detail {
            background: #f8f9fd;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 12px;
        }

        .account-detail span {
            color: #8490a3;
            font-size: 12px;
        }

        .account-detail h6 {
            font-weight: bold;
            margin: 6px 0 0;
        }

        @media(max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }

            .main {
                margin-left: 0;
                padding: 18px;
            }

            .topbar {
                flex-wrap: wrap;
            }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <!-- Sidebar -->
    <div class="sidebar">

        <div class="brand">
            <i class="fa-solid fa-building-columns"></i>
            NovaBank
        </div>

        <div class="menu-title">MY BANKING</div>

        <a href="CustomerDashboard.aspx" class="active">
            <i class="fa-solid fa-house"></i> Dashboard
        </a>

        <a href="MyProfile.aspx">
            <i class="fa-solid fa-user"></i> My Profile
        </a>

        <a href="MyAccount.aspx">
            <i class="fa-solid fa-wallet"></i> My Account
        </a>

        <div class="menu-title">TRANSACTIONS</div>

        <a href="DepositHistory.aspx">
            <i class="fa-solid fa-circle-arrow-down"></i> Deposit History
        </a>

        <a href="WithdrawalHistory.aspx">
            <i class="fa-solid fa-circle-arrow-up"></i> Withdrawal History
        </a>

        <a href="TransactionHistory.aspx">
            <i class="fa-solid fa-clock-rotate-left"></i> Transactions
        </a>

        <div class="menu-title">SETTINGS</div>

        <a href="ChangePassword.aspx">
            <i class="fa-solid fa-lock"></i> Change Password
        </a>

        <a href="Transfer.aspx">
            <i class="fa-solid fa-money-bill-transfer"></i> Fund Transfer
        </a>

        <a href="Logout.aspx" class="logout">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>

    </div>

    <!-- Main Content -->
    <div class="main">

        <!-- Topbar -->
        <div class="topbar">
            <div>
                <h2>My Dashboard</h2>
                <small class="text-secondary">
                    Welcome to your personal banking space
                </small>
            </div>

            <div class="profile">
                <i class="fa-solid fa-circle-user text-primary"></i>
                <asp:Label ID="lblCustomerName" runat="server"
                    Text="Customer"></asp:Label>
            </div>
        </div>

        <!-- Welcome Banner -->
        <div class="welcome">
            <h3>Hello, <asp:Label ID="lblWelcomeName"
                runat="server" Text="Customer"></asp:Label>!</h3>

            <p>Welcome back! Here's your account overview.</p>
        </div>

        <div class="row g-4">

            <!-- Balance Card -->
            <div class="col-lg-6">
                <div class="balance-card">

                    <small>
                        <i class="fa-solid fa-wallet me-2"></i>
                        AVAILABLE BALANCE
                    </small>

                    <h2>
                        ₹<asp:Label ID="lblBalance"
                            runat="server" Text="0.00"></asp:Label>
                    </h2>

                    <small>Account Number</small>

                    <div class="account-number">
                        <asp:Label ID="lblAccountNo"
                            runat="server" Text="XXXXXXXXXX"></asp:Label>
                    </div>

                    <div class="mt-3">
                        <small>Account Holder</small>
                        <h6>
                            <asp:Label ID="lblAccountHolder"
                                runat="server" Text="Customer Name"></asp:Label>
                        </h6>
                    </div>

                </div>
            </div>

            <!-- Account Details -->
            <div class="col-lg-6">
                <div class="stat-card h-100">

                    <h5 class="mb-3">Account Information</h5>

                    <div class="account-detail">
                        <span>Account Type</span>
                        <h6>
                            <asp:Label ID="lblAccountType"
                                runat="server" Text="Savings"></asp:Label>
                        </h6>
                    </div>

                    <div class="account-detail">
                        <span>Account Status</span>
                        <h6>
                            <asp:Label ID="lblAccountStatus"
                                runat="server" Text="Active"></asp:Label>
                        </h6>
                    </div>

                    <div class="account-detail">
                        <span>Account Opening Date</span>
                        <h6>
                            <asp:Label ID="lblOpenDate"
                                runat="server" Text="Not Available"></asp:Label>
                        </h6>
                    </div>

                </div>
            </div>

        </div>

        <!-- Summary Cards -->
        <div class="row g-4 mt-1">

            <div class="col-md-6 col-xl-4">
                <div class="stat-card">
                    <div class="stat-icon green">
                        <i class="fa-solid fa-arrow-down"></i>
                    </div>
                    <h6>Total Deposits</h6>
                    <h3>
                        ₹<asp:Label ID="lblTotalDeposit"
                            runat="server" Text="0.00"></asp:Label>
                    </h3>
                </div>
            </div>

            <div class="col-md-6 col-xl-4">
                <div class="stat-card">
                    <div class="stat-icon orange">
                        <i class="fa-solid fa-arrow-up"></i>
                    </div>
                    <h6>Total Withdrawals</h6>
                    <h3>
                        ₹<asp:Label ID="lblTotalWithdraw"
                            runat="server" Text="0.00"></asp:Label>
                    </h3>
                </div>
            </div>

            <div class="col-md-6 col-xl-4">
                <div class="stat-card">
                    <div class="stat-icon blue">
                        <i class="fa-solid fa-receipt"></i>
                    </div>
                    <h6>Total Transactions</h6>
                    <h3>
                        <asp:Label ID="lblTotalTransactions"
                            runat="server" Text="0"></asp:Label>
                    </h3>
                </div>
            </div>

        </div>

       

</form>
</body>
</html>

