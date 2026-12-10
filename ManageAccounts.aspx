<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageAccounts.aspx.cs" Inherits="bankmgmt.ManageAccounts" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="nb" TagName="Nav" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Accounts - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link href="styles/bank.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
    <nb:Nav runat="server" Active="accounts" />
    <div class="main">
        <div class="topbar"><div><h2>Manage Accounts</h2><small class="text-secondary">Open accounts, create logins, and change status</small></div></div>
        <div class="section-card">
            <h5>Open An Account</h5>
            <div class="form-row">
                <div class="field"><label>CUSTOMER</label><asp:DropDownList ID="ddlCustomer" runat="server" /></div>
                <div class="field"><label>ACCOUNT TYPE</label>
                    <asp:DropDownList ID="ddlType" runat="server">
                        <asp:ListItem>Savings</asp:ListItem>
                        <asp:ListItem>Current</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="field"><label>OPENING BALANCE</label><asp:TextBox ID="txtBalance" runat="server" Text="0" /></div>
            <asp:Button ID="btnOpen" runat="server" Text="Open Account" CssClass="btn-bank" OnClick="btnOpen_Click" />
            <asp:Label ID="lblOpen" runat="server" />
        </div>
        <div class="section-card">
            <h5>Create Customer Login</h5>
            <div class="field"><label>CUSTOMER</label><asp:DropDownList ID="ddlLoginCustomer" runat="server" /></div>
            <div class="form-row">
                <div class="field"><label>USERNAME</label><asp:TextBox ID="txtUsername" runat="server" /></div>
                <div class="field"><label>PASSWORD</label><asp:TextBox ID="txtPassword" runat="server" TextMode="Password" /></div>
            </div>
            <div class="field"><label>CONFIRM PASSWORD</label><asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" /></div>
            <asp:Button ID="btnLogin" runat="server" Text="Create Login" CssClass="btn-bank" OnClick="btnLogin_Click" />
            <asp:Label ID="lblLogin" runat="server" />
        </div>
        <div class="section-card">
            <h5>Account Status</h5>
            <div class="field"><label>CUSTOMER</label><asp:DropDownList ID="ddlStatusCustomer" runat="server" /></div>
            <asp:Button ID="btnActive" runat="server" Text="Mark Active" CssClass="btn-bank" OnClick="btnActive_Click" />
            <asp:Button ID="btnInactive" runat="server" Text="Mark Inactive" CssClass="btn-bank secondary" OnClick="btnInactive_Click" />
            <asp:Label ID="lblStatus" runat="server" />
        </div>
        <div class="section-card">
            <h5>All Accounts</h5>
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None" EmptyDataText="No accounts yet.">
                <Columns>
                    <asp:BoundField DataField="accno" HeaderText="Account" />
                    <asp:BoundField DataField="name" HeaderText="Customer" />
                    <asp:BoundField DataField="acc_type" HeaderText="Type" />
                    <asp:BoundField DataField="balance" HeaderText="Balance" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="status" HeaderText="Status" />
                    <asp:BoundField DataField="open_date" HeaderText="Opened" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</form>
</body>
</html>
