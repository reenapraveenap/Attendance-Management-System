using AMS.Utilities;
using AMSBAL;
using AMSDAL;
using Newtonsoft.Json;
using System;
using System.Data;
using System.Web.Services;


namespace AMS.Views
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static  string GetLogin(LoginData data)

        {
            
            string Result = "";
            try
            {
                LoginBAL objBAL = new LoginBAL();
                DataSet ds = objBAL.GetLogin(data);
                if (ds.Tables.Count > 1)
                {
                    Result = JsonConvert.SerializeObject(ds);
                    Result=Result.Replace(@"\", string.Empty);

                }
                else
                {
                    DataTable dt = ds.Tables[0];
                    Result = JsonConvert.SerializeObject(dt);
                    Result = Result.Replace(@"\", string.Empty);
                }
            }
            catch (Exception ex)
            {
                Exceptions.LogException("GetLogin", "101" , ex.Message);
            }
            return Result;

        }
    }
}