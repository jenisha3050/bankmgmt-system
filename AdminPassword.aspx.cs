using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class AdminPassword : AdminPage
    {
        protected TextBox txtCurrent;
        protected TextBox txtNew;
        protected TextBox txtConfirm;
        protected Label lblMessage;

        protected void btnSave_Click(object sender, EventArgs e)
        {
            PageUi.Show(lblMessage, BankData.ChangeAdminPassword(AdminId, txtCurrent.Text, txtNew.Text, txtConfirm.Text));
        }
    }
}
