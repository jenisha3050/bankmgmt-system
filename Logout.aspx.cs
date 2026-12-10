using System;
using System.Web.UI;

namespace bankmgmt
{
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string portal = Session["portal"] as string;
            Session.Clear();
            Session.Abandon();
            Response.Redirect(portal == "admin" ? "login.aspx" : "customerLogin.aspx");
        }
    }
}
