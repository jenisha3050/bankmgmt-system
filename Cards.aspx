<%@ Page Title="Cards - Nova Bank" Language="C#" MasterPageFile="~/Public.master" AutoEventWireup="true" Inherits="bankmgmt.PublicPage" %>
<asp:Content ContentPlaceHolderID="Main" runat="server">
    <section class="page-hero">
        <h1>Debit Cards</h1>
        <p>Cards are issued at the branch against an active savings or current account. This online branch shows the account the card would draw from.</p>
    </section>
    <section class="section">
        <div class="card-box">
            <p>Open an account online, then visit a branch with your customer id to request a card. Card spend is not processed on this site.</p>
            <a class="btn-public" href="OpenAccount.aspx">Open An Account</a>
        </div>
    </section>
</asp:Content>
