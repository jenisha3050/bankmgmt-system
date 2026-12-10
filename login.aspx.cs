using System;
using System.Web.UI;

namespace bankmgmt
{
    public partial class login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnlogin_Click(object sender, EventArgs e)
        {
            try
            {
                int adminId;
                string username;
                BankResult result = BankData.AdminLogin(txtUsername.Text, txtPassword.Text, out adminId, out username);
                if (!result.Ok)
                {
                    lblMessage.Text = result.Message;
                    return;
                }

                Session.Clear();
                Session["portal"] = "admin";
                Session["adminid"] = adminId;
                Session["Username"] = username;
                Response.Redirect("AdminDashboard.aspx");
            }
            catch (System.Threading.ThreadAbortException)
            {
                throw;
            }
            catch (Exception)
            {
                lblMessage.Text = "Sign-in is unavailable right now.";
            }
        }
    }
}
