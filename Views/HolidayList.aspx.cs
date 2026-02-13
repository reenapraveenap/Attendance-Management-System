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
    public partial class HolidayList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string username = Session["Username"].ToString();  
            Label lblUser = Master.FindControl("user") as Label;
            if (lblUser != null)
            {
                lblUser.Text = username;
                lblUser.ForeColor = System.Drawing.Color.White;
            }
        }
        [WebMethod]
        public static string GetHolidayList()
        {
            string jsonResult = "";
            HolidayListBAL holidayListBAL = new HolidayListBAL();
            DataTable dataTable = holidayListBAL.GetHolidayList();
            jsonResult = JsonConvert.SerializeObject(dataTable);    
            return jsonResult;  

        }
    }
}