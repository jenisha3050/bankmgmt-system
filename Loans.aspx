<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Loans.aspx.cs" Inherits="bankmgmt.Loans" %>
<%@ Register Src="~/Controls/AdminNav.ascx" TagPrefix="nb" TagName="Nav" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Loan Applications - NovaBank</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet" />
    <link href="styles/bank.css" rel="stylesheet" />
</head>
<body>
<form id="form1" runat="server">
    <nb:Nav runat="server" Active="loans" />
    <div class="main">
        <div class="topbar"><div><h2>Loan Applications</h2><small class="text-secondary">Approving a loan credits the customer's first account</small></div></div>
        <div class="section-card">
            <asp:Label ID="lblMessage" runat="server" />
            <asp:GridView ID="gv" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None"
                DataKeyNames="loan_id" EmptyDataText="No applications yet." OnRowCommand="gv_RowCommand">
                <Columns>
                    <asp:BoundField DataField="loan_id" HeaderText="Id" />
                    <asp:BoundField DataField="name" HeaderText="Customer" />
                    <asp:BoundField DataField="loan_type" HeaderText="Type" />
                    <asp:BoundField DataField="amount" HeaderText="Amount" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="tenure_months" HeaderText="Months" />
                    <asp:BoundField DataField="status" HeaderText="Status" />
                    <asp:BoundField DataField="applied_on" HeaderText="Applied" />
                    <asp:TemplateField HeaderText="">
                        <ItemTemplate>
                            <asp:LinkButton runat="server" CommandName="approve" CommandArgument='<%# Eval("loan_id") %>'
                                Text="Approve" Visible='<%# Eval("status").ToString() == "Pending" %>' CausesValidation="false" />
                            <asp:LinkButton runat="server" CommandName="reject" CommandArgument='<%# Eval("loan_id") %>'
                                Text="Reject" Visible='<%# Eval("status").ToString() == "Pending" %>' CausesValidation="false" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</form>
</body>
</html>
