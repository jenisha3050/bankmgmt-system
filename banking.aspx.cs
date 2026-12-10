using System;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public partial class banking : AdminPage
    {
        private const string SelectedCustomerIdKey = "SelectedCustomerId";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                bindgv();
            }
        }

        public void bindgv()
        {
            gv.DataSource = BankData.CustomerGrid();
            gv.DataBind();
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            Show(BankData.CreateCustomer(txtname.Text, txtadd.Text, txtphone.Text, txtadhar.Text));
            bindgv();
        }

        protected void gv_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (gv.SelectedDataKey == null || gv.SelectedDataKey.Value == null)
                {
                    Show(BankResult.Fail("Please select a customer."));
                    return;
                }

                int id = Convert.ToInt32(gv.SelectedDataKey.Value);
                CustomerRecord customer = BankData.FindCustomer(id);
                if (customer == null)
                {
                    Show(BankResult.Fail("The selected customer could not be loaded."));
                    return;
                }

                ViewState[SelectedCustomerIdKey] = id;
                txtname.Text = customer.Name;
                txtadd.Text = customer.Address;
                txtphone.Text = customer.Phone;
                txtadhar.Text = customer.Adhar;
                lbl.Text = string.Empty;
            }
            catch (Exception)
            {
                Show(BankResult.Fail("The selected customer could not be loaded."));
            }
        }

        protected void gv_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            if (gv.DataKeys == null || e.RowIndex < 0 || e.RowIndex >= gv.DataKeys.Count)
            {
                Show(BankResult.Fail("The customer to delete could not be found."));
                return;
            }

            int id = Convert.ToInt32(gv.DataKeys[e.RowIndex].Value);
            BankResult result = BankData.DeleteCustomer(id);
            if (result.Ok && ViewState[SelectedCustomerIdKey] != null &&
                Convert.ToInt32(ViewState[SelectedCustomerIdKey]) == id)
            {
                ViewState.Remove(SelectedCustomerIdKey);
            }

            Show(result);
            bindgv();
        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            int id;
            if (!TryGetSelectedCustomerId(out id))
            {
                Show(BankResult.Fail("Please select a customer to update."));
                return;
            }

            Show(BankData.UpdateCustomer(id, txtname.Text, txtadd.Text, txtphone.Text, txtadhar.Text));
            bindgv();
        }

        private bool TryGetSelectedCustomerId(out int id)
        {
            id = 0;
            if (gv.SelectedDataKey != null && gv.SelectedDataKey.Value != null)
            {
                id = Convert.ToInt32(gv.SelectedDataKey.Value);
                ViewState[SelectedCustomerIdKey] = id;
                return true;
            }

            if (ViewState[SelectedCustomerIdKey] != null)
            {
                id = Convert.ToInt32(ViewState[SelectedCustomerIdKey]);
                return true;
            }

            return false;
        }

        private void Show(BankResult result)
        {
            lbl.Text = result.Message;
            lbl.ForeColor = result.Ok
                ? System.Drawing.Color.FromArgb(19, 156, 123)
                : System.Drawing.Color.FromArgb(192, 57, 43);
        }
    }
}
