using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class Transactions : AdminPage
    {
        protected GridView gv;

        protected void Page_Load(object sender, System.EventArgs e)
        {
            gv.DataSource = BankData.Transactions(null);
            gv.DataBind();
        }
    }
}
