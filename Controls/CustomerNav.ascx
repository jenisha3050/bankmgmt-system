<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="CustomerNav.ascx.cs" Inherits="bankmgmt.Controls.CustomerNav" %>
<div class="sidebar">
    <div class="brand">
        <i class="fa-solid fa-building-columns"></i>
        NovaBank
    </div>
    <div class="menu-title">MY BANKING</div>
    <a href="customerDashboard.aspx" class="<%= Css("dashboard") %>"><i class="fa-solid fa-house"></i> Dashboard</a>
    <a href="MyProfile.aspx" class="<%= Css("profile") %>"><i class="fa-solid fa-user"></i> My Profile</a>
    <a href="MyAccount.aspx" class="<%= Css("account") %>"><i class="fa-solid fa-wallet"></i> My Account</a>
    <div class="menu-title">TRANSACTIONS</div>
    <a href="CustomerDeposit.aspx" class="<%= Css("deposit") %>"><i class="fa-solid fa-circle-arrow-down"></i> Deposit</a>
    <a href="CustomerWithdraw.aspx" class="<%= Css("withdraw") %>"><i class="fa-solid fa-circle-arrow-up"></i> Withdraw</a>
    <a href="Transfer.aspx" class="<%= Css("transfer") %>"><i class="fa-solid fa-money-bill-transfer"></i> Fund Transfer</a>
    <a href="DepositHistory.aspx" class="<%= Css("deposits") %>"><i class="fa-solid fa-circle-arrow-down"></i> Deposit History</a>
    <a href="WithdrawalHistory.aspx" class="<%= Css("withdrawals") %>"><i class="fa-solid fa-circle-arrow-up"></i> Withdrawal History</a>
    <a href="TransactionHistory.aspx" class="<%= Css("transactions") %>"><i class="fa-solid fa-clock-rotate-left"></i> Transactions</a>
    <div class="menu-title">SETTINGS</div>
    <a href="ChangePassword.aspx" class="<%= Css("password") %>"><i class="fa-solid fa-lock"></i> Change Password</a>
    <a href="Logout.aspx" class="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a>
</div>
