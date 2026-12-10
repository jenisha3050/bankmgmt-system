using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class Transfer : CustomerPage
    {
        protected DropDownList ddlFrom;
        protected TextBox txtTo;
        protected TextBox txtAmount;
        protected Label lblMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                PageUi.BindAccounts(ddlFrom, BankData.Accounts(CustomerId));
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            int fromAcc;
            int toAcc;
            int amount;
            if (!PageUi.TryId(ddlFrom, out fromAcc) || !PageUi.TryAmount(txtTo.Text, out toAcc) || !PageUi.TryAmount(txtAmount.Text, out amount))
            {
                PageUi.Show(lblMessage, BankResult.Fail("Choose your account, a destination account number, and an amount."));
                return;
            }

            BankResult result = BankData.Transfer(fromAcc, toAcc, amount, CustomerId);
            PageUi.Show(lblMessage, result);
            if (result.Ok)
            {
                txtAmount.Text = string.Empty;
                txtTo.Text = string.Empty;
                PageUi.BindAccounts(ddlFrom, BankData.Accounts(CustomerId));
            }
        }
    }
}
