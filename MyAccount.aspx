<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyAccount.aspx.cs" Inherits="bankmgmt.MyAccount" %>
<%@ Register Src="~/Controls/CustomerNav.ascx" TagPrefix="nb" TagName="Nav" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>My Account - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link href="styles/bank.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
    <nb:Nav runat="server" Active="account" />
    <div class="main">
        <div class="topbar">
            <div>
                <h2>My Account</h2>
                <small class="text-secondary">Accounts opened in your name</small>
            </div>
        </div>
        <div class="section-card">
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None"
                EmptyDataText="No account has been opened yet.">
                <Columns>
                    <asp:BoundField DataField="accno" HeaderText="Account" />
                    <asp:BoundField DataField="acc_type" HeaderText="Type" />
                    <asp:BoundField DataField="balance" HeaderText="Balance" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="status" HeaderText="Status" />
                    <asp:BoundField DataField="open_date" HeaderText="Opened" />
                </Columns>
            </asp:GridView>
            <div style="margin-top:18px;">
                <a href="Transfer.aspx" class="btn-bank" style="display:inline-block;text-decoration:none;">Fund Transfer</a>
            </div>
        </div>
    </div>
</form>
</body>
</html>
