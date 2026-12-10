using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class ChangePassword : CustomerPage
    {
        protected TextBox txtCurrent;
        protected TextBox txtNew;
        protected TextBox txtConfirm;
        protected Label lblMessage;

        protected void btnSave_Click(object sender, EventArgs e)
        {
            PageUi.Show(lblMessage, BankData.ChangeCustomerPassword(CustomerId, LoginRowId, txtCurrent.Text, txtNew.Text, txtConfirm.Text));
        }
    }
}
