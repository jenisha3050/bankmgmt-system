namespace bankmgmt
{
    public partial class MyAccount : CustomerPage
    {
        protected global::System.Web.UI.WebControls.GridView gv;

        protected void Page_Load(object sender, System.EventArgs e)
        {
            gv.DataSource = BankData.Accounts(CustomerId);
            gv.DataBind();
        }
    }
}
