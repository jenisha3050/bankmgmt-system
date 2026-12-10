<%@ Page Title="Open An Account - Nova Bank" Language="C#" MasterPageFile="~/Public.master" AutoEventWireup="true" CodeBehind="OpenAccount.aspx.cs" Inherits="bankmgmt.OpenAccount" %>
<asp:Content ContentPlaceHolderID="Main" runat="server">
    <section class="page-hero">
        <h1>Open An Account</h1>
        <p>Create your customer profile, login, and first account.</p>
    </section>
    <section class="section">
        <div class="card-box">
            <div class="row g-3">
                <div class="col-md-6 field"><label>FULL NAME</label><asp:TextBox ID="txtName" runat="server" /></div>
                <div class="col-md-6 field"><label>ADDRESS</label><asp:TextBox ID="txtAddress" runat="server" /></div>
                <div class="col-md-6 field"><label>PHONE NUMBER</label><asp:TextBox ID="txtPhone" runat="server" MaxLength="10" /></div>
                <div class="col-md-6 field"><label>AADHAAR NUMBER</label><asp:TextBox ID="txtAdhar" runat="server" MaxLength="12" /></div>
                <div class="col-md-6 field"><label>USERNAME</label><asp:TextBox ID="txtUsername" runat="server" /></div>
                <div class="col-md-6 field"><label>ACCOUNT TYPE</label>
                    <asp:DropDownList ID="ddlType" runat="server">
                        <asp:ListItem>Savings</asp:ListItem>
                        <asp:ListItem>Current</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-6 field"><label>PASSWORD</label><asp:TextBox ID="txtPassword" runat="server" TextMode="Password" /></div>
                <div class="col-md-6 field"><label>CONFIRM PASSWORD</label><asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" /></div>
            </div>
            <asp:Button ID="btnOpen" runat="server" Text="Open Account" CssClass="btn-public" OnClick="btnOpen_Click" />
            <asp:Label ID="lblMessage" runat="server" />
        </div>
    </section>
</asp:Content>
