using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AMS.Views
{
    public partial class StudentDashBoardMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
       

        protected void btnlogout_Click(object sender, EventArgs e)
        {
            HttpContext context = HttpContext.Current;
            context.Session.Abandon();
            context.Session.RemoveAll();
            Response.Redirect("Login.aspx");
        }
    }
}