using AMSBAL;
using iTextSharp.text.pdf;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace AMS.Views
{
    public partial class OTPvalidation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (!IsPostBack)
            //{
            //    if (Session["userid"] != null)
            //    {
            //        string userId = Session["userid"].ToString();
            //        txtName.Value = $"{userId}";
            //    }
            //    if (Session["phnnumber"] != null)
            //    {
            //        string phonenumber = Session["phnnumber"].ToString();
            //        txtPhonenumber.Value = $"{phonenumber}";
            //    }
            //}
        }
        [WebMethod]

        public static string InsertStudentVerification(string name, string phonenumber)
        {
            string jsonResult = "";
            OTPValidationBAl objOTPValidationBAL = new OTPValidationBAl();
            DataTable dataTable = objOTPValidationBAL.InsertStudentVerification(name, phonenumber);
            jsonResult = JsonConvert.SerializeObject(dataTable);
            return jsonResult;

        }
        [WebMethod]
        public static string GetOTP(string SentOTP)
        {
            string jsonResult = "";
            OTPValidationBAl objOTPValidationBAL = new OTPValidationBAl();
            DataTable dataTable = objOTPValidationBAL.GetOTP(SentOTP);
            jsonResult = JsonConvert.SerializeObject(dataTable);
            return jsonResult;

        }

    }
}