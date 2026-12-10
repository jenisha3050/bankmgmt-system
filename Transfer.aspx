<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Transfer.aspx.cs" Inherits="bankmgmt.Transfer" %>
<%@ Register Src="~/Controls/CustomerNav.ascx" TagPrefix="nb" TagName="Nav" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Fund Transfer - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link href="styles/bank.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
    <nb:Nav runat="server" Active="transfer" />
    <div class="main">
        <div class="topbar"><div><h2>Fund Transfer</h2><small class="text-secondary">Move money to another NovaBank account</small></div></div>
        <div class="section-card">
            <div class="field">
                <label>FROM YOUR ACCOUNT</label>
                <asp:DropDownList ID="ddlFrom" runat="server" />
            </div>
            <div class="field">
                <label>TO ACCOUNT NUMBER</label>
                <asp:TextBox ID="txtTo" runat="server" placeholder="Enter account number" />
            </div>
            <div class="field">
                <label>AMOUNT</label>
                <asp:TextBox ID="txtAmount" runat="server" placeholder="Enter amount" />
            </div>
            <asp:Button ID="btnSave" runat="server" Text="Transfer" CssClass="btn-bank" OnClick="btnSave_Click" />
            <asp:Label ID="lblMessage" runat="server" />
        </div>
    </div>
</form>
</body>
</html>
