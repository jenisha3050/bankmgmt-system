using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class ForgotPassword : PublicPage
    {
        protected TextBox txtUsername;
        protected TextBox txtPhone;
        protected TextBox txtPassword;
        protected TextBox txtConfirm;
        protected Label lblMessage;

        protected void btnSave_Click(object sender, EventArgs e)
        {
            PageUi.Show(lblMessage, BankData.ResetPassword(txtUsername.Text, txtPhone.Text, txtPassword.Text, txtConfirm.Text));
        }
    }
}
