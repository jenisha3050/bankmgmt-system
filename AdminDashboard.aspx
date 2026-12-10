<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="bankmgmt.AdminDashboard" %>



<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Dashboard - NovaBank</title>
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
            margin-bottom: 40px;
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

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            gap: 15px;
        }

        .topbar h2 {
            font-size: 25px;
            font-weight: bold;
            margin: 0;
        }

        .admin-info {
            background: white;
            padding: 10px 17px;
            border-radius: 12px;
            box-shadow: 0 3px 15px #00000008;
        }

        .welcome {
            background: linear-gradient(120deg, #5145cd, #8874f5);
            padding: 30px;
            border-radius: 18px;
            color: white;
            margin-bottom: 28px;
        }

        .welcome h3 {
            font-size: 25px;
            font-weight: bold;
        }

        .welcome p {
            margin: 8px 0 0;
            color: #e8e5ff;
        }

        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 22px;
            box-shadow: 0 4px 20px #00000006;
            height: 100%;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 20px;
            margin-bottom: 17px;
        }

        .blue { background: #e8f0ff; color: #3974e8; }
        .green { background: #e4f8ed; color: #18a058; }
        .orange { background: #fff1df; color: #ed941f; }
        .purple { background: #f0eaff; color: #8055dc; }

        .stat-card h6 {
            color: #8490a3;
            font-size: 13px;
        }

        .stat-card h3 {
            font-size: 25px;
            font-weight: bold;
            margin-top: 8px;
        }

        .section-card {
            background: white;
            border-radius: 15px;
            padding: 23px;
            margin-top: 28px;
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

        .logout {
            color: #ff8585 !important;
            margin-top: 30px;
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
            <i class="fa-solid fa-building-columns"></i> NovaBank
        </div>

        <div class="menu-title">MAIN MENU</div>

        <a href="AdminDashboard.aspx" class="active">
            <i class="fa-solid fa-chart-pie"></i> Dashboard
        </a>

        <a href="banking.aspx">
            <i class="fa-solid fa-users"></i> Customers
        </a>

        <a href="ManageAccounts.aspx">
            <i class="fa-solid fa-wallet"></i> Manage Accounts
        </a>

        <div class="menu-title">BANKING</div>

        <a href="Deposit.aspx">
            <i class="fa-solid fa-circle-arrow-down"></i> Deposits
        </a>

        <a href="Withdraw.aspx">
            <i class="fa-solid fa-circle-arrow-up"></i> Withdrawals
        </a>

        <a href="Transactions.aspx">
            <i class="fa-solid fa-clock-rotate-left"></i> Transactions
        </a>

        <a href="Loans.aspx">
            <i class="fa-solid fa-file-invoice-dollar"></i> Loan Applications
        </a>

        <a href="Logout.aspx">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>

        

       

    </div>

    <!-- Main Content -->
    <div class="main">

        <div class="topbar">
            <div>
                <h2>Dashboard</h2>
                <small class="text-secondary">Banking Management Overview</small>
            </div>

            <div class="admin-info">
                <i class="fa-solid fa-circle-user text-primary"></i>
                <asp:Label ID="lblAdminName" runat="server"
                    Text="Admin"></asp:Label>
            </div>
        </div>

        <!-- Welcome Banner -->
        <div class="welcome">
            <h3>Welcome to NovaBank Admin Panel!</h3>
            <p>Manage customers, accounts and banking transactions from one place.</p>
        </div>

        <!-- Summary Cards -->
        <div class="row g-4">

            <div class="col-md-6 col-xl-3">
                <div class="stat-card">
                    <div class="stat-icon blue">
                        <i class="fa-solid fa-users"></i>
                    </div>
                    <h6>Total Customers</h6>
                    <h3>
                        <asp:Label ID="lblCustomers" runat="server" Text="0"></asp:Label>
                    </h3>
                </div>
            </div>

            <div class="col-md-6 col-xl-3">
                <div class="stat-card">
                    <div class="stat-icon green">
                        <i class="fa-solid fa-wallet"></i>
                    </div>
                    <h6>Total Accounts</h6>
                    <h3>
                        <asp:Label ID="lblAccounts" runat="server" Text="0"></asp:Label>
                    </h3>
                </div>
            </div>

            <div class="col-md-6 col-xl-3">
                <div class="stat-card">
                    <div class="stat-icon orange">
                        <i class="fa-solid fa-money-bill-transfer"></i>
                    </div>
                    <h6>Total Deposits</h6>
                    <h3>
                        ₹<asp:Label ID="lblDeposits" runat="server" Text="0.00"></asp:Label>
                    </h3>
                </div>
            </div>

            <div class="col-md-6 col-xl-3">
                <div class="stat-card">
                    <div class="stat-icon purple">
                        <i class="fa-solid fa-arrow-up-from-bracket"></i>
                    </div>
                    <h6>Total Withdrawals</h6>
                    <h3>
                        ₹<asp:Label ID="lblWithdrawals" runat="server" Text="0.00"></asp:Label>
                    </h3>
                </div>
            </div>

        </div>

        
        

    </div>

</form>
</body>
</html>

