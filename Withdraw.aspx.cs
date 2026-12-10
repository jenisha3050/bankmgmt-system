using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class Withdraw : AdminPage
    {
        protected DropDownList ddlAccount;
        protected TextBox txtAmount;
        protected Label lblMessage;
        protected GridView gv;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindAll();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            int accno;
            int amount;
            if (!PageUi.TryId(ddlAccount, out accno) || !PageUi.TryAmount(txtAmount.Text, out amount))
            {
                PageUi.Show(lblMessage, BankResult.Fail("Select an account and enter a whole amount."));
                return;
            }

            BankResult result = BankData.Withdraw(accno, amount, null);
            PageUi.Show(lblMessage, result);
            if (result.Ok)
            {
                txtAmount.Text = string.Empty;
                BindAll();
            }
        }

        private void BindAll()
        {
            PageUi.BindAccounts(ddlAccount, BankData.Accounts(null));
            gv.DataSource = BankData.Withdrawals(null);
            gv.DataBind();
        }
    }
}
