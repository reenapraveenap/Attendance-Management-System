using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AMS.Views
{
    public partial class StudentDB_ContactUs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string UserName = Session["UserName"].ToString();
            Label lblUser= Master.FindControl("user") as Label;
            if (lblUser != null)
            {
                lblUser.Text = UserName;
                lblUser.ForeColor = System.Drawing.Color.White;
            }
        }
    }
}