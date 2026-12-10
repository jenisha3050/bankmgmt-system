<%@ Page Title="Forgot Password - Nova Bank" Language="C#" MasterPageFile="~/Public.master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="bankmgmt.ForgotPassword" %>
<asp:Content ContentPlaceHolderID="Main" runat="server">
    <section class="page-hero">
        <h1>Forgot Password</h1>
        <p>Use the username and phone number on the account.</p>
    </section>
    <section class="section">
        <div class="card-box">
            <div class="field"><label>USERNAME</label><asp:TextBox ID="txtUsername" runat="server" /></div>
            <div class="field"><label>PHONE NUMBER</label><asp:TextBox ID="txtPhone" runat="server" MaxLength="10" /></div>
            <div class="field"><label>NEW PASSWORD</label><asp:TextBox ID="txtPassword" runat="server" TextMode="Password" /></div>
            <div class="field"><label>CONFIRM PASSWORD</label><asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" /></div>
            <asp:Button ID="btnSave" runat="server" Text="Update Password" CssClass="btn-public" OnClick="btnSave_Click" />
            <asp:Label ID="lblMessage" runat="server" />
            <p style="margin-top:18px;"><a href="customerLogin.aspx">Back to customer login</a></p>
        </div>
    </section>
</asp:Content>
