<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WithdrawalHistory.aspx.cs" Inherits="bankmgmt.WithdrawalHistory" %>
<%@ Register Src="~/Controls/CustomerNav.ascx" TagPrefix="nb" TagName="Nav" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Withdrawal History - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link href="styles/bank.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
    <nb:Nav runat="server" Active="withdrawals" />
    <div class="main">
        <div class="topbar"><div><h2>Withdrawal History</h2><small class="text-secondary">Money taken from your accounts</small></div></div>
        <div class="section-card">
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None" EmptyDataText="No withdrawals yet.">
                <Columns>
                    <asp:BoundField DataField="d_date" HeaderText="Date" />
                    <asp:BoundField DataField="accno" HeaderText="Account" />
                    <asp:BoundField DataField="d_amount" HeaderText="Amount" DataFormatString="{0:N2}" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</form>
</body>
</html>
