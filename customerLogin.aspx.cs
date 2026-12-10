using System;
using System.Web.UI;

namespace bankmgmt
{
    public partial class customerLogin : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lbluser.Text = string.Empty;
            }
        }

        protected void btnclogin_Click(object sender, EventArgs e)
        {
            try
            {
                int customerId;
                int loginRowId;
                string username;
                BankResult result = BankData.CustomerLogin(txtUsername.Text, txtPassword.Text, out customerId, out loginRowId, out username);
                if (!result.Ok)
                {
                    lbluser.Text = result.Message;
                    return;
                }

                Session.Clear();
                Session["portal"] = "customer";
                Session["loginid"] = customerId;
                Session["authlogin"] = loginRowId;
                Session["username"] = username;
                Response.Redirect("customerDashboard.aspx");
            }
            catch (System.Threading.ThreadAbortException)
            {
                throw;
            }
            catch (Exception)
            {
                lbluser.Text = "Sign-in is unavailable right now.";
            }
        }
    }
}
