<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="banking.aspx.cs" Inherits="bankmgmt.banking" %>




<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>NovaBank | Customer Management</title>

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
            letter-spacing: 1px;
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

        /* Main Content */

        .main {
            flex: 1;
            min-width: 0;
            padding: 35px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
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

        .admin {
            background: white;
            padding: 12px 18px;
            border-radius: 12px;
            box-shadow: 0 5px 20px #1b29450b;
            font-size: 13px;
            font-weight: 600;
        }

        /* Welcome Banner */

        .banner {
            background: linear-gradient(110deg, #5145cd, #9176f5);
            color: white;
            padding: 28px 32px;
            border-radius: 18px;
            margin-bottom: 30px;
            box-shadow: 0 12px 30px #6957d52c;
        }

        .banner h2 {
            font-size: 22px;
            margin-bottom: 10px;
        }

        .banner p {
            font-size: 13px;
            color: #e2ddff;
        }

        /* Form Card */

        .card {
            background: white;
            padding: 28px;
            border-radius: 17px;
            box-shadow: 0 5px 25px #2634540a;
            margin-bottom: 28px;
        }

        .card-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .card-heading h2 {
            font-size: 19px;
            font-weight: 700;
        }

        .tag {
            background: #eeebff;
            color: #6756d8;
            padding: 8px 13px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 22px;
        }

        .field label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 9px;
            color: #536078;
        }

        .field input {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #e2e6ef;
            border-radius: 9px;
            outline: none;
            font-size: 13px;
            font-family: inherit;
            transition: .3s;
        }

        .field input:focus {
            border-color: #7966e8;
            box-shadow: 0 0 0 3px #7966e81c;
        }

        .actions {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        .btn {
            padding: 13px 25px;
            border: none;
            border-radius: 9px;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            transition: .3s;
        }

        .btn-submit {
            background: #6254d9;
            color: white;
        }

        .btn-update {
            background: #e8f8f4;
            color: #139c7b;
        }

        .btn:hover {
            transform: translateY(-2px);
            opacity: .9;
        }

        .message {
            display: inline-block;
            color: #139c7b;
            font-size: 13px;
            margin-top: 15px;
            font-weight: 600;
        }

        .validation {
            color: #dc3545;
            font-size: 11px;
        }

        /* GridView */

        .table-wrap {
            overflow-x: auto;
            width: 100%;
        }

        .bank-grid {
            width: 100%;
            border-collapse: collapse;
            font-size: 12px;
            white-space: nowrap;
        }

        .bank-grid th {
            background: #f5f5fc;
            color: #6b7187;
            padding: 16px 14px;
            text-align: left;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: .5px;
        }

        .bank-grid td {
            padding: 16px 14px;
            border-bottom: 1px solid #eef0f5;
            color: #47536b;
        }

        .bank-grid tr:hover td {
            background: #faf9ff;
        }

        .bank-grid a {
            color: #6958d9;
            text-decoration: none;
            font-weight: 700;
            margin-right: 8px;
        }

        .bank-grid a:hover {
            text-decoration: underline;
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

            .form-grid {
                grid-template-columns: 1fr;
            }

            .topbar h1 {
                font-size: 21px;
            }

            .admin {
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
            <a href="AdminDashboard.aspx">▦ &nbsp; Dashboard</a>
            <a href="banking.aspx" class="active">♙ &nbsp; Customers</a>
            <a href="ManageAccounts.aspx">▣ &nbsp; Accounts</a>
            <a href="Deposit.aspx">↗ &nbsp; Deposits</a>
            <a href="Withdraw.aspx">↙ &nbsp; Withdrawals</a>
            <a href="Transactions.aspx">▤ &nbsp; Transactions</a>
        </div>

        <div class="menu-title">MANAGEMENT</div>

        <div class="menu">
            <a href="AdminPassword.aspx">⚙ &nbsp; Settings</a>
            <a href="Logout.aspx">⇥ &nbsp; Logout</a>
        </div>

    </aside>

    <!-- Main Content -->

    <main class="main">

        <div class="topbar">
            <div>
                <h1>Customer Management</h1>
                <p>Manage your bank customers and their information.</p>
            </div>

            <div class="admin">♙ &nbsp; Administrator</div>
        </div>

        <div class="banner">
            <h2>Welcome to NovaBank!</h2>
            <p>Manage customer records securely and efficiently.</p>
        </div>

        <!-- Customer Form -->

        <div class="card">

            <div class="card-heading">
                <h2>Customer Information</h2>
                <span class="tag">CUSTOMER PROFILE</span>
            </div>

            <div class="form-grid">

                <div class="field">
                    <label>FULL NAME</label>
                    <asp:TextBox ID="txtname" runat="server"
                        placeholder="Enter customer name"></asp:TextBox>
                </div>

                <div class="field">
                    <label>ADDRESS</label>
                    <asp:TextBox ID="txtadd" runat="server"
                        placeholder="Enter address"></asp:TextBox>
                </div>

                <div class="field">
                    <label>PHONE NUMBER</label>
                    <asp:TextBox ID="txtphone" runat="server"
                        TextMode="Phone"
                        placeholder="Enter phone number"></asp:TextBox>
                </div>

                <div class="field">
                    <label>ADHAAR NUMBER</label>
                    <asp:TextBox ID="txtadhar" runat="server"
                        MaxLength="12"
                        placeholder="Enter 12 digit number"></asp:TextBox>

                    <asp:RegularExpressionValidator
                        ID="RegularExpressionValidator1"
                        runat="server"
                        ControlToValidate="txtadhar"
                        ValidationExpression="^[0-9]{12}$"
                        ErrorMessage="Enter valid 12 digit number"
                        CssClass="validation"
                        Display="Dynamic">
                    </asp:RegularExpressionValidator>
                </div>

            </div>

            <div class="actions">

                <asp:Button ID="btnsubmit" runat="server"
                    Text="＋ Add Customer"
                    CssClass="btn btn-submit"
                    OnClick="btnsubmit_Click" />

                <asp:Button ID="btnupdate" runat="server"
                    Text="↻ Update Customer"
                    CssClass="btn btn-update"
                    OnClick="btnupdate_Click" />

            </div>

            <asp:Label ID="lbl" runat="server"
                CssClass="message"></asp:Label>

        </div>

        <!-- Customer Table -->

        <div class="card">

            <div class="card-heading">
                <h2>Registered Customers</h2>
                <span class="tag">CUSTOMER RECORDS</span>
            </div>

            <div class="table-wrap">

                <asp:GridView ID="gv" runat="server"
                    AutoGenerateColumns="True"
                    AutoGenerateDeleteButton="True"
                    AutoGenerateSelectButton="True"
                    DataKeyNames="id"
                    CssClass="bank-grid"
                    GridLines="None"
                    CausesValidation="false"
                    OnRowDeleting="gv_RowDeleting"
                    OnSelectedIndexChanged="gv_SelectedIndexChanged"
                    EmptyDataText="No customer records found.">

                </asp:GridView>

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
