using AMSBAL;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AMS.Views
{
    public partial class RegisteredStaff : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
         public static string GetStaffData()
        {
            string jsonResult = "";
            RegisteredStaffBAL registeredStaffBAL = new RegisteredStaffBAL();
            DataSet dataset = registeredStaffBAL.GetStaffData();
            jsonResult = JsonConvert.SerializeObject(dataset);
            return jsonResult;
        }
    }
}