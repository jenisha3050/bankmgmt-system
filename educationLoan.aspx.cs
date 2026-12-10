using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class EducationLoan : PublicPage
    {
        protected Panel pnlLogin;
        protected Panel pnlApply;
        protected TextBox txtAmount;
        protected TextBox txtTenure;
        protected Label lblMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            bool signedIn = Session["portal"] as string == "customer" && Session["loginid"] != null;
            pnlLogin.Visible = !signedIn;
            pnlApply.Visible = signedIn;
        }

        protected void btnApply_Click(object sender, EventArgs e)
        {
            if (Session["loginid"] == null)
            {
                Response.Redirect("customerLogin.aspx");
                return;
            }

            int amount;
            int tenure;
            if (!PageUi.TryAmount(txtAmount.Text, out amount) || !PageUi.TryAmount(txtTenure.Text, out tenure))
            {
                PageUi.Show(lblMessage, BankResult.Fail("Enter a whole amount and tenure."));
                return;
            }

            PageUi.Show(lblMessage, BankData.ApplyLoan(Convert.ToInt32(Session["loginid"]), "Education", amount, tenure));
        }
    }
}
