using System;
using System.Configuration;
using System.IO;
using System.Web;
using System.Web.SessionState;

namespace AMS.Views
{
    /// <summary>
    /// Summary description for Handler1
    /// </summary>
    public class Handler1 : IHttpHandler,IRequiresSessionState
    {

        public void ProcessRequest(HttpContext context)
        {
            
            try
            {
                if (context.Request.Files.Count > 0)
                {
                    HttpPostedFile file = context.Request.Files[0];
                    string fileName = Path.GetFileName(file.FileName);
                    string uploadDirectory = ConfigurationManager.AppSettings["UploadFile"].ToString();
                    string filePath = (uploadDirectory + fileName);
                    file.SaveAs(filePath);
                    context.Session["file"] = filePath;
                    context.Response.Write("File uploaded successfully.");
                }
                else
                {
                    context.Response.Write("No file found in the request.");
                }
            }
            catch (Exception ex)
            {
                context.Response.Write("Error: " + ex.Message);
            }
        }

        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}