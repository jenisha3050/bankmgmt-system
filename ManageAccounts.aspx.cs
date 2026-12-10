using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class ManageAccounts : AdminPage
    {
        protected DropDownList ddlCustomer;
        protected DropDownList ddlType;
        protected TextBox txtBalance;
        protected Label lblOpen;
        protected DropDownList ddlLoginCustomer;
        protected TextBox txtUsername;
        protected TextBox txtPassword;
        protected TextBox txtConfirm;
        protected Label lblLogin;
        protected DropDownList ddlStatusCustomer;
        protected Label lblStatus;
        protected GridView gv;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindLists();
                BindGrid();
            }
        }

        protected void btnOpen_Click(object sender, EventArgs e)
        {
            int customerId;
            int balance;
            if (!PageUi.TryId(ddlCustomer, out customerId) || !PageUi.TryAmount(txtBalance.Text, out balance))
            {
                PageUi.Show(lblOpen, BankResult.Fail("Select a customer and a whole opening balance."));
                return;
            }

            PageUi.Show(lblOpen, BankData.OpenAdditionalAccount(customerId, ddlType.SelectedValue, balance));
            txtBalance.Text = "0";
            BindGrid();
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            int customerId;
            if (!PageUi.TryId(ddlLoginCustomer, out customerId))
            {
                PageUi.Show(lblLogin, BankResult.Fail("Select a customer."));
                return;
            }

            PageUi.Show(lblLogin, BankData.CreateLogin(customerId, txtUsername.Text, txtPassword.Text, txtConfirm.Text));
            txtUsername.Text = string.Empty;
        }

        protected void btnActive_Click(object sender, EventArgs e)
        {
            SetCustomerStatus(true);
        }

        protected void btnInactive_Click(object sender, EventArgs e)
        {
            SetCustomerStatus(false);
        }

        private void SetCustomerStatus(bool active)
        {
            int customerId;
            if (!PageUi.TryId(ddlStatusCustomer, out customerId))
            {
                PageUi.Show(lblStatus, BankResult.Fail("Select a customer."));
                return;
            }

            PageUi.Show(lblStatus, BankData.SetStatus(customerId, active));
            BindGrid();
        }

        private void BindLists()
        {
            var customers = BankData.Customers();
            PageUi.BindCustomers(ddlCustomer, customers);
            PageUi.BindCustomers(ddlLoginCustomer, customers);
            PageUi.BindCustomers(ddlStatusCustomer, customers);
        }

        private void BindGrid()
        {
            gv.DataSource = BankData.Accounts(null);
            gv.DataBind();
        }
    }
}
