using System;

namespace bankmgmt
{
    public partial class MyProfile : CustomerPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                CustomerRecord customer = BankData.FindCustomer(CustomerId);
                if (customer == null)
                {
                    Session.Clear();
                    Response.Redirect("customerLogin.aspx");
                    return;
                }

                lblId.Text = customer.Id.ToString();
                lblCustomerName.Text = customer.Name;
                lblName.Text = customer.Name;
                lblAddress.Text = customer.Address;
                lblPhone.Text = customer.Phone;
                lblAdhar.Text = BankData.MaskAdhar(customer.Adhar);
                statusBadge.InnerText = customer.Status;
            }
            catch (System.Threading.ThreadAbortException)
            {
                throw;
            }
            catch (Exception)
            {
                lblId.Text = "Unavailable";
            }
        }
    }
}
