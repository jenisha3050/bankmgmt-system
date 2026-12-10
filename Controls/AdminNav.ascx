<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="AdminNav.ascx.cs" Inherits="bankmgmt.Controls.AdminNav" %>
<div class="sidebar">
    <div class="brand">
        <i class="fa-solid fa-building-columns"></i> NovaBank
    </div>
    <div class="menu-title">MAIN MENU</div>
    <a href="AdminDashboard.aspx" class="<%= Css("dashboard") %>"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
    <a href="banking.aspx" class="<%= Css("customers") %>"><i class="fa-solid fa-users"></i> Customers</a>
    <a href="ManageAccounts.aspx" class="<%= Css("accounts") %>"><i class="fa-solid fa-wallet"></i> Manage Accounts</a>
    <div class="menu-title">BANKING</div>
    <a href="Deposit.aspx" class="<%= Css("deposit") %>"><i class="fa-solid fa-circle-arrow-down"></i> Deposits</a>
    <a href="Withdraw.aspx" class="<%= Css("withdraw") %>"><i class="fa-solid fa-circle-arrow-up"></i> Withdrawals</a>
    <a href="Transactions.aspx" class="<%= Css("transactions") %>"><i class="fa-solid fa-clock-rotate-left"></i> Transactions</a>
    <a href="Loans.aspx" class="<%= Css("loans") %>"><i class="fa-solid fa-file-invoice-dollar"></i> Loan Applications</a>
    <div class="menu-title">SETTINGS</div>
    <a href="AdminPassword.aspx" class="<%= Css("password") %>"><i class="fa-solid fa-lock"></i> Change Password</a>
    <a href="Logout.aspx" class="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
</div>
