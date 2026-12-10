<%@ Page Title="Savings Account - Nova Bank" Language="C#" MasterPageFile="~/Public.master" AutoEventWireup="true" Inherits="bankmgmt.PublicPage" %>
<asp:Content ContentPlaceHolderID="Main" runat="server">
    <section class="page-hero">
        <h1>Savings Account</h1>
        <p>Keep everyday money in your name, check the balance, and move it when you need to.</p>
    </section>
    <section class="section">
        <div class="card-box">
            <h2>Included</h2>
            <ul>
                <li>Balance on your dashboard</li>
                <li>Deposits, withdrawals, and transfers</li>
                <li>A full transaction history</li>
            </ul>
            <a class="btn-public" href="OpenAccount.aspx?type=Savings">Open A Savings Account</a>
        </div>
    </section>
</asp:Content>
