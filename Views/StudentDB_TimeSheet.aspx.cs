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
    public partial class StudentDB_TimeSheet : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string username =Session ["UserName"].ToString();
            Label lblUser = Master.FindControl("user") as Label;
            if (lblUser != null)
            {
                lblUser.Text = username;
                lblUser.ForeColor = System.Drawing.Color.White;
            }

        }
        [WebMethod]
        public static string GetReleasedData()
        {
            string jsonResult = "";
            StudentDB_TimeSheetBAL studentDB_TimeSheetBAL = new StudentDB_TimeSheetBAL();
            DataTable dataTable = studentDB_TimeSheetBAL.GetReleasedData();
            jsonResult=JsonConvert.SerializeObject(dataTable);
            return jsonResult;  
        }

        [WebMethod]
        public static string InsertSelectedDate(string selectedDate)
        {
            string jsonResult = "";
            StudentDB_TimeSheetBAL studentDB_TimeSheetBAL = new StudentDB_TimeSheetBAL();
            DataTable dataTable = studentDB_TimeSheetBAL.InsertSelectedDate(selectedDate);
            jsonResult = JsonConvert.SerializeObject(dataTable);
            return jsonResult;
        }

        [WebMethod]
        public static string GetParticularDate()
        {
            string jsonResult = "";
            StudentDB_TimeSheetBAL studentDB_TimeSheetBAL = new StudentDB_TimeSheetBAL();
            DataTable dataTable = studentDB_TimeSheetBAL.GetParticularDate();
            jsonResult = JsonConvert.SerializeObject(dataTable);
            return jsonResult;
        }
    }
}