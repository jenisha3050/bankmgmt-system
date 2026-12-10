<%@ Page Title="Current Account - Nova Bank" Language="C#" MasterPageFile="~/Public.master" AutoEventWireup="true" Inherits="bankmgmt.PublicPage" %>
<asp:Content ContentPlaceHolderID="Main" runat="server">
    <section class="page-hero">
        <h1>Current Account</h1>
        <p>A working account for frequent deposits and withdrawals.</p>
    </section>
    <section class="section">
        <div class="card-box">
            <h2>Included</h2>
            <ul>
                <li>The same transfer and history tools as a savings account</li>
                <li>A separate account number and balance</li>
                <li>Branch control over active and inactive status</li>
            </ul>
            <a class="btn-public" href="OpenAccount.aspx?type=Current">Open A Current Account</a>
        </div>
    </section>
</asp:Content>
