<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Withdraw.aspx.cs" Inherits="bankmgmt.Withdraw" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="nb" TagName="Nav" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Withdrawals - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link href="styles/bank.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
    <nb:Nav runat="server" Active="withdraw" />
    <div class="main">
        <div class="topbar"><div><h2>Withdrawals</h2><small class="text-secondary">Debit a customer account</small></div></div>
        <div class="section-card">
            <div class="field"><label>ACCOUNT</label><asp:DropDownList ID="ddlAccount" runat="server" /></div>
            <div class="field"><label>AMOUNT</label><asp:TextBox ID="txtAmount" runat="server" /></div>
            <asp:Button ID="btnSave" runat="server" Text="Post Withdrawal" CssClass="btn-bank" OnClick="btnSave_Click" />
            <asp:Label ID="lblMessage" runat="server" />
        </div>
        <div class="section-card">
            <h5>Recent Withdrawals</h5>
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None" EmptyDataText="No withdrawals yet.">
                <Columns>
                    <asp:BoundField DataField="d_date" HeaderText="Date" />
                    <asp:BoundField DataField="name" HeaderText="Customer" />
                    <asp:BoundField DataField="accno" HeaderText="Account" />
                    <asp:BoundField DataField="d_amount" HeaderText="Amount" DataFormatString="{0:N2}" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</form>
</body>
</html>
