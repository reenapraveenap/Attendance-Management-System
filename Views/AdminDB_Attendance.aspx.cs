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
    public partial class AdminDB_Attendance : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }
        [WebMethod]
        public static string ReleaseMonth_Insert(string year, string month)
        {
            string jsonResult = "";
            AdminDB_AttendanceBAL adminDB_AttendanceBAL = new AdminDB_AttendanceBAL();
            DataTable dataTable = adminDB_AttendanceBAL.ReleaseMonth_Insert(year, month);
            jsonResult = JsonConvert.SerializeObject(dataTable);
             return jsonResult;  
        }
    }
}