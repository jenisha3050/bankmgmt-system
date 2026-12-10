using System;
using System.Data;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace bankmgmt
{
    public class CustomerPage : Page
    {
        protected int CustomerId
        {
            get { return Convert.ToInt32(Session["loginid"]); }
        }

        protected int LoginRowId
        {
            get { return Session["authlogin"] == null ? 0 : Convert.ToInt32(Session["authlogin"]); }
        }

        protected override void OnInit(EventArgs e)
        {
            if (Session["portal"] as string != "customer" || Session["loginid"] == null)
            {
                Response.Redirect("~/customerLogin.aspx");
                return;
            }

            base.OnInit(e);
        }
    }

    public class AdminPage : Page
    {
        protected int AdminId
        {
            get { return Convert.ToInt32(Session["adminid"]); }
        }

        protected override void OnInit(EventArgs e)
        {
            if (Session["portal"] as string != "admin" || Session["adminid"] == null)
            {
                Response.Redirect("~/login.aspx");
                return;
            }

            base.OnInit(e);
        }
    }

    public class PublicPage : Page
    {
    }

    public static class PageUi
    {
        public static void Show(Label label, BankResult result)
        {
            label.Text = result.Message;
            label.CssClass = result.Ok ? "msg-ok" : "msg-err";
        }

        public static void BindAccounts(DropDownList list, DataTable table)
        {
            string selected = list.SelectedValue;
            list.Items.Clear();
            list.Items.Add(new ListItem("Select account", ""));
            foreach (DataRow row in table.Rows)
            {
                string text = Convert.ToString(row["accno"]) + " — " +
                              Convert.ToString(row["name"]) + " — " +
                              Convert.ToString(row["acc_type"]) + " — " +
                              BankData.Money(row["balance"]);
                list.Items.Add(new ListItem(text, Convert.ToString(row["accno"])));
            }

            if (list.Items.FindByValue(selected) != null)
            {
                list.SelectedValue = selected;
            }
        }

        public static void BindCustomers(DropDownList list, DataTable table)
        {
            string selected = list.SelectedValue;
            list.Items.Clear();
            list.Items.Add(new ListItem("Select customer", ""));
            foreach (DataRow row in table.Rows)
            {
                list.Items.Add(new ListItem(
                    Convert.ToString(row["name"]) + " (" + Convert.ToString(row["id"]) + ")",
                    Convert.ToString(row["id"])));
            }

            if (list.Items.FindByValue(selected) != null)
            {
                list.SelectedValue = selected;
            }
        }

        public static bool TryId(DropDownList list, out int id)
        {
            return int.TryParse(list.SelectedValue, NumberStyles.Integer, CultureInfo.InvariantCulture, out id);
        }

        public static bool TryAmount(string text, out int amount)
        {
            return int.TryParse((text ?? string.Empty).Trim(), NumberStyles.Integer, CultureInfo.InvariantCulture, out amount);
        }
    }
}
