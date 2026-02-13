using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using AMSDAL;

namespace AMS.Views
{
    public partial class LetterGeneration : System.Web.UI.Page
    {
    //    protected void Page_Load(object sender, EventArgs e)
    //    {
    //       string UserName = Session["UserName"].ToString();
    //        Label lblUser = Master.FindControl("user") as Label;
    //        if (lblUser != null)
    //        {
    //            lblUser.Text = UserName;
    //            lblUser.ForeColor = System.Drawing.Color.White;
    //        }


    //        BindLetterGenerationData(UserName);
    //    }

    //    public void BindLetterGenerationData(string UserName)
    //    {
    //        HttpContext context = HttpContext.Current;
    //        DataTable dt = new DataTable(UserName);
    //        try
    //        {
    //            SqlConnection objsqlConnection = new SqlConnection(Connection.con_to_DAL);
    //            objsqlConnection.Open();
    //            SqlCommand cmd = objsqlConnection.CreateCommand();
    //            cmd.CommandText = "GetLetterGenarationInfo";
    //            cmd.CommandType = System.Data.CommandType.StoredProcedure;
    //            cmd.Parameters.AddWithValue("@UserName", UserName);
    //            SqlDataAdapter sqlDataAdapter = new SqlDataAdapter(cmd);
    //            sqlDataAdapter.Fill(dt);
    //            string Date = DateTime.Now.ToString("MMMM dd, yyyy");
    //            string FullName = dt.Rows[0]["FullName"].ToString();
    //            string Email = dt.Rows[0]["Email"].ToString();
    //            string PhoneNumber = dt.Rows[0]["PhoneNumber"].ToString();
    //            string Branch = dt.Rows[0]["Branch"].ToString();
    //            string Gender = dt.Rows[0]["Gender"].ToString();
    //            StudentLetterData offerData = new StudentLetterData
    //            {
    //                Date = DateTime.Now.ToString("MMMM dd, yyyy"),
    //                FullName = FullName,
    //                Email = Email,
    //                PhoneNumber = PhoneNumber,
    //                Branch = Branch,
    //                Gender = Gender

    //            };
    //            string templatePath = Server.MapPath("../LetterGeneration.html");
    //            string templateContent = File.ReadAllText(templatePath);
    //            string letterContent = ReplacePlaceholders(templateContent, offerData);
    //            HttpResponse response = HttpContext.Current.Response;
    //            response.Clear();
    //            response.ContentType = "text/html";
    //            Response.Write(letterContent);
    //            //string virtualPath = HttpContext.Current.Request.ApplicationPath;
    //            //string tempFileName = Path.Combine(Server.MapPath(virtualPath), Guid.NewGuid().ToString() + ".html");
    //            //File.WriteAllText(tempFileName, letterContent);
    //            //Response.Redirect($"../../../LetterGenerationCan.html\"?file={HttpUtility.UrlEncode(Path.GetFileName(tempFileName))}", true);
    //            HttpContext.Current.ApplicationInstance.CompleteRequest();
    //        }
    //        catch (Exception ex)
    //        {
    //            throw new Exception(ex.Message);
    //        }
    //    }
    //    private string ReplacePlaceholders(string template, StudentLetterData data)
    //    {
    //        string result = template
    //            .Replace("{Date}", data.Date)
    //            .Replace("[Student Name]", data.FullName)
    //            .Replace("[Email]", data.Email)
    //            .Replace("[Gender]", data.Gender)
    //            .Replace("[Branch]", data.Branch)
    //            .Replace("[Phone Number]", data.PhoneNumber);
                

    //        return result;
    //    }
    //    public class StudentLetterData
    //    {
    //        public string FullName { get; set; }
    //        public string Email { get; set; }
    //        public string PhoneNumber { get; set; }
    //        public string Date { get; set; }
    //        public string Branch { get; set; }
    //        public string Gender { get; set; }
           
    //    }
    public DataTable GetLetterGenarationInfo(string UserName)
        {
            SqlConnection con = new SqlConnection(Connection.con_to_DAL);
            DataTable datatable = new DataTable(UserName);
            SqlCommand cmd;
            try
            {
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                cmd = con.CreateCommand();
                cmd.CommandText = "GetSStudentInformation";
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@UserName", UserName);
                
                SqlDataAdapter sqlDataAdapter = new SqlDataAdapter(cmd);
                sqlDataAdapter.Fill(datatable);
            }

            catch (Exception ex)
            {
                throw new Exception(ex.Message);
            }
            return datatable;
        }
    }
    }
