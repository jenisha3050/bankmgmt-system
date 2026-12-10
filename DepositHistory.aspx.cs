using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class DepositHistory : CustomerPage
    {
        protected GridView gv;

        protected void Page_Load(object sender, System.EventArgs e)
        {
            gv.DataSource = BankData.Deposits(CustomerId);
            gv.DataBind();
        }
    }
}
