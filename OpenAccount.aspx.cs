using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class OpenAccount : PublicPage
    {
        protected TextBox txtName;
        protected TextBox txtAddress;
        protected TextBox txtPhone;
        protected TextBox txtAdhar;
        protected TextBox txtUsername;
        protected DropDownList ddlType;
        protected TextBox txtPassword;
        protected TextBox txtConfirm;
        protected Label lblMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string type = Request.QueryString["type"];
                if (string.Equals(type, "Current", StringComparison.OrdinalIgnoreCase))
                {
                    ddlType.SelectedValue = "Current";
                }
            }
        }

        protected void btnOpen_Click(object sender, EventArgs e)
        {
            int accountNo;
            BankResult result = BankData.OpenAccount(
                txtName.Text, txtAddress.Text, txtPhone.Text, txtAdhar.Text,
                txtUsername.Text, txtPassword.Text, txtConfirm.Text, ddlType.SelectedValue, out accountNo);
            PageUi.Show(lblMessage, result);
            if (result.Ok)
            {
                txtName.Text = txtAddress.Text = txtPhone.Text = txtAdhar.Text = txtUsername.Text = string.Empty;
            }
        }
    }
}
