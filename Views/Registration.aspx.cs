using AMS.Utilities;
using AMSBAL;
using AMSDAL;
using Newtonsoft.Json;
using System;
using System.Data;
using System.Web.Services;


namespace AMS.Views
{
    public partial class Registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static string InsertData(UserData data)

        {
            string Result = "";
            try
            {
                RegistrationBAL objBAL = new RegistrationBAL();
                DataTable dt = objBAL.InsertData(data);
                if (dt.Rows.Count != 0)
                {
                    Result = JsonConvert.SerializeObject(dt);
                    Result.Replace(@"\", string.Empty);
                }
            }
            catch (Exception ex)
            {
                Exceptions.LogException("InsertData", "101", ex.Message);//InsertData is methodname,Exceptions is class
            }
            return Result;

        }
        [WebMethod]
        public static string GetBranch()

        {
            string result = "";
            try
            {
                RegistrationBAL objBAL = new RegistrationBAL();
                DataTable dt = objBAL.GetBranch();
                if (dt.Rows.Count != 0)
                {
                    result = JsonConvert.SerializeObject(dt);
                    result.Replace(@"\", string.Empty);
                }
            }
            catch (Exception ex)
            {
                
                Exceptions.LogException("GetBranch", "101", ex.Message);
            }
            return result;

        }
    }
}