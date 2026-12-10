using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class WithdrawalHistory : CustomerPage
    {
        protected GridView gv;

        protected void Page_Load(object sender, System.EventArgs e)
        {
            gv.DataSource = BankData.Withdrawals(CustomerId);
            gv.DataBind();
        }
    }
}
