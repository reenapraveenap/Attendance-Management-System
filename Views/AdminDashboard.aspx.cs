using AMSBAL;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AMS.Views
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static string  GetCount()
        {
            string JsonResult = "";
            AdminDashboardBAL dashBoardBAL = new AdminDashboardBAL();
            DataSet dataset = dashBoardBAL.GetCount();
            JsonResult =JsonConvert.SerializeObject(dataset);
            return JsonResult;

        }

    }
}