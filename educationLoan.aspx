<%@ Page Title="Education Loan - Nova Bank" Language="C#" MasterPageFile="~/Public.master" AutoEventWireup="true" CodeBehind="educationLoan.aspx.cs" Inherits="bankmgmt.EducationLoan" %>
<asp:Content ContentPlaceHolderID="Main" runat="server">
    <section class="page-hero">
        <h1>Education Loan</h1>
        <p>Borrow for course fees. A branch officer reviews the application and, if it is approved, credits your first account.</p>
    </section>
    <section class="section">
        <div class="row g-4">
            <div class="col-lg-6">
                <h2>What you need</h2>
                <ul>
                    <li>An active NovaBank customer profile</li>
                    <li>A savings or current account for the credit</li>
                    <li>A requested amount from 1,000 to 1,00,00,000</li>
                    <li>A tenure from 6 to 360 months</li>
                </ul>
            </div>
            <div class="col-lg-6">
                <div class="card-box">
                    <asp:Panel ID="pnlLogin" runat="server">
                        <h2>Apply</h2>
                        <p>Sign in with your customer login to submit an application.</p>
                        <a class="btn-public" href="customerLogin.aspx">Customer Login</a>
                    </asp:Panel>
                    <asp:Panel ID="pnlApply" runat="server" Visible="false">
                        <h2>Apply</h2>
                        <div class="field"><label>AMOUNT</label><asp:TextBox ID="txtAmount" runat="server" /></div>
                        <div class="field"><label>TENURE IN MONTHS</label><asp:TextBox ID="txtTenure" runat="server" /></div>
                        <asp:Button ID="btnApply" runat="server" Text="Submit Application" CssClass="btn-public" OnClick="btnApply_Click" />
                        <asp:Label ID="lblMessage" runat="server" />
                    </asp:Panel>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
