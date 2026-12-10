using System;

namespace bankmgmt
{
    public partial class customerDashboard : CustomerPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            CustomerHome home = BankData.LoadCustomerHome(CustomerId);
            lblCustomerName.Text = home.Name;
            lblWelcomeName.Text = home.Name;
            lblBalance.Text = home.Balance;
            lblAccountNo.Text = home.AccountNo;
            lblAccountHolder.Text = home.Holder;
            lblAccountType.Text = home.AccountType;
            lblAccountStatus.Text = home.Status;
            lblOpenDate.Text = home.OpenDate;
            lblTotalDeposit.Text = home.Deposits;
            lblTotalWithdraw.Text = home.Withdrawals;
            lblTotalTransactions.Text = home.Transactions;
        }
    }
}
