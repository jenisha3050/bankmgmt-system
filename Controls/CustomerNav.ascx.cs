using System;

namespace bankmgmt.Controls
{
    public partial class CustomerNav : System.Web.UI.UserControl
    {
        public string Active { get; set; }

        protected string Css(string key)
        {
            return string.Equals(Active, key, StringComparison.OrdinalIgnoreCase) ? "active" : string.Empty;
        }
    }
}
