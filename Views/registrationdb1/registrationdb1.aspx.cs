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

namespace AMS.Views.registrationdb1
{
    public partial class registrationdb1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        //public static DataSet Get_RegisteredStudents()
        //{

        //    RegisteredStudentDB_BAL objBal = new RegisteredStudentDB_BAL();
        //    DataSet dataSet = objBal.Get_RegisteredStudents();
        //    //JsonResult=JsonConvert.SerializeObject(dataSet);
        //    //return JsonResult;
        //    return dataSet;
        //}

        public static string Get_RegisteredStudents()
        {
            string JsonResult = "";
            RegisteredStudentDB_BAL objBal = new RegisteredStudentDB_BAL();
            DataSet dataSet = objBal.Get_RegisteredStudents();
            JsonResult = JsonConvert.SerializeObject(dataSet);
            return JsonResult;
        }
    }
}