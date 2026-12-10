using System;

namespace bankmgmt
{
    public partial class AdminDashboard : AdminPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblAdminName.Text = Convert.ToString(Session["Username"]);
            if (string.IsNullOrWhiteSpace(lblAdminName.Text))
            {
                lblAdminName.Text = "Admin";
            }

            AdminHome home = BankData.LoadAdminHome();
            lblCustomers.Text = home.Customers.ToString();
            lblAccounts.Text = home.Accounts.ToString();
            lblDeposits.Text = home.Deposits;
            lblWithdrawals.Text = home.Withdrawals;
        }
    }
}
