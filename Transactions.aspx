<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Transactions.aspx.cs" Inherits="bankmgmt.Transactions" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="nb" TagName="Nav" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Transactions - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link href="styles/bank.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
    <nb:Nav runat="server" Active="transactions" />
    <div class="main">
        <div class="topbar"><div><h2>Transactions</h2><small class="text-secondary">Every deposit and withdrawal</small></div></div>
        <div class="section-card">
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None" EmptyDataText="No transactions yet.">
                <Columns>
                    <asp:BoundField DataField="txn_date" HeaderText="Date" />
                    <asp:BoundField DataField="txn_type" HeaderText="Type" />
                    <asp:BoundField DataField="name" HeaderText="Customer" />
                    <asp:BoundField DataField="accno" HeaderText="Account" />
                    <asp:BoundField DataField="amount" HeaderText="Amount" DataFormatString="{0:N2}" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</form>
</body>
</html>
