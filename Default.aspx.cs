using System;
using System.Web.UI;

namespace bankmgmt
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Redirect("landingNova.aspx");
        }
    }
}
