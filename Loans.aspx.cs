using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class Loans : AdminPage
    {
        protected Label lblMessage;
        protected GridView gv;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        protected void gv_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int loanId;
            if ((e.CommandName != "approve" && e.CommandName != "reject") || !int.TryParse(Convert.ToString(e.CommandArgument), out loanId))
            {
                return;
            }

            PageUi.Show(lblMessage, BankData.DecideLoan(loanId, e.CommandName == "approve"));
            BindGrid();
        }

        private void BindGrid()
        {
            gv.DataSource = BankData.Loans();
            gv.DataBind();
        }
    }
}
