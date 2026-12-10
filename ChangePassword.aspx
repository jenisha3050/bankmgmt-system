<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="bankmgmt.ChangePassword" %>
<%@ Register Src="~/Controls/CustomerNav.ascx" TagPrefix="nb" TagName="Nav" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Change Password - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link href="styles/bank.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
    <nb:Nav runat="server" Active="password" />
    <div class="main">
        <div class="topbar"><div><h2>Change Password</h2><small class="text-secondary">Use a password you do not use anywhere else</small></div></div>
        <div class="section-card">
            <div class="field"><label>CURRENT PASSWORD</label><asp:TextBox ID="txtCurrent" runat="server" TextMode="Password" /></div>
            <div class="field"><label>NEW PASSWORD</label><asp:TextBox ID="txtNew" runat="server" TextMode="Password" /></div>
            <div class="field"><label>CONFIRM PASSWORD</label><asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" /></div>
            <asp:Button ID="btnSave" runat="server" Text="Update Password" CssClass="btn-bank" OnClick="btnSave_Click" />
            <asp:Label ID="lblMessage" runat="server" />
        </div>
    </div>
</form>
</body>
</html>
