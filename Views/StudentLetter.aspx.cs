using AMSDAL;
using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data.SqlClient;
using System.Data;
using System.Web.DynamicData;
using iTextSharp.text;
using iTextSharp.text.html.simpleparser;
using iTextSharp.text.pdf;
using iTextSharp.tool.xml;

namespace AMS.Views
{
    public partial class StudentLetter : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string UserName = Session["UserName"].ToString();
            Label lblUser = Master.FindControl("user") as Label;
            if (lblUser != null)
            {
                lblUser.Text = UserName;
                lblUser.ForeColor = System.Drawing.Color.White;

            }

            DataTable dataTable = GetLetterGenerationInfo(UserName);

            // Call the method to retrieve data and populate the controls
            GetLetterGenerationInfo(dataTable);
            //BindLetterGenerationData(UserName);
        }

        public void GetLetterGenerationInfo(DataTable dataTable)
        {
            // Use DataTableReader to read data from DataTable
            using (DataTableReader reader = dataTable.CreateDataReader())
            {
                if (reader.Read())
                {
                    studentName.Text = reader["FullName"].ToString();
                    branch.Text = reader["Branch"].ToString();
                    email.Text = reader["Email"].ToString();
                    phoneNumber.Text = reader["PhoneNumber"].ToString();
                    //percentage.Text = reader["Percentage"].ToString();
                    gender.Text = reader["Gender"].ToString();
                }
            }
        }

        protected void btnDownloadpdf_Click(object sender, EventArgs e)
        {
            Response.ContentType = "application/pdf";
            Response.AddHeader("content-disposition", "attachment;filename=students.pdf");
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            StringWriter sw = new StringWriter();
            HtmlTextWriter hw = new HtmlTextWriter(sw);
            letterGenerationpdf.RenderControl(hw);
            StringReader sr = new StringReader(sw.ToString());
            Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 10f, 0f);
            HTMLWorker htmlparser = new HTMLWorker(pdfDoc);
            PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
            pdfDoc.Open();
            htmlparser.Parse(sr);
            pdfDoc.Close();
            Response.Write(pdfDoc);
            Response.End();

            //    try
            //    {
            //        using (MemoryStream memoryStream = new MemoryStream())
            //        {
            //            Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 10f, 0f);
            //            PdfWriter pdfWriter = PdfWriter.GetInstance(pdfDoc, memoryStream);

            //            pdfDoc.Open();

            //            // Get the HTML content from the ASPX page
            //            string letterContent = RenderControlToString(letterGenerationpdf);

            //            using (StringReader sr = new StringReader(letterContent))
            //            {
            //                // Use HTMLWorker to parse HTML and add it to the document
            //                HTMLWorker htmlparser = new HTMLWorker(pdfDoc);
            //                htmlparser.Parse(sr);
            //            }

            //            // Close the document
            //            pdfDoc.Close();

            //            // Set the response headers for downloading the PDF
            //            Response.ContentType = "application/pdf";
            //            Response.AddHeader("content-disposition", "attachment;filename=students.pdf");

            //            // Write the PDF content to the response stream
            //            Response.BinaryWrite(memoryStream.ToArray());
            //        }
            //    }
            //    catch (Exception ex)
            //    {
            //        // Log or handle the exception
            //        // For debugging purposes, you can inspect 'ex.Message' to see more details
            //    }
            //    finally
            //    {
            //        // End the response
            //        Response.End();
            //    }

            //}
            //private string RenderControlToString(Control control)
            //{
            //    using (StringWriter sw = new StringWriter())
            //    {
            //        using (HtmlTextWriter hw = new HtmlTextWriter(sw))
            //        {
            //            // Render the control into the HTMLTextWriter
            //            control.RenderControl(hw);

            //            // Get the rendered HTML content
            //            return sw.ToString();
            //        }
            //    }
        }


        //protected void btnDownloadpdf_Click(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        // Create a MemoryStream to store the PDF content
        //        using (MemoryStream memoryStream = new MemoryStream())
        //        {
        //            // Create a PdfWriter instance with the MemoryStream
        //            using (PdfWriter pdfWriter = new PdfWriter(memoryStream))
        //            {
        //                // Create a PdfDocument with the PdfWriter
        //                using (PdfDocument pdfDoc = new PdfDocument(pdfWriter))
        //                {
        //                    // Create a Document instance for adding elements
        //                    Document document = new Document(pdfDoc);

        //                    // Create an XMLWorkerHelper instance to parse HTML content
        //                    IText.Kernel.Utils.XmlWorkerHelper.GetInstance().ParseXHtml(pdfWriter, pdfDoc, new StringReader(RenderHtml()));

        //                    // Close the document
        //                    document.Close();
        //                }
        //            }

        //            // Set the response headers for downloading the PDF
        //            Response.ContentType = "application/pdf";
        //            Response.AddHeader("content-disposition", "attachment;filename=students.pdf");

        //            // Write the PDF content to the response stream
        //            Response.BinaryWrite(memoryStream.ToArray());
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        // Log or handle the exception
        //        // For debugging purposes, you can inspect 'ex.Message' to see more details
        //    }
        //    finally
        //    {
        //        // End the response
        //        Response.End();
        //    }
        //}

        //private string RenderHtml()
        //{
        //    // Use your existing logic to render the HTML content of the ASPX page
        //    // and return it as a string.
        //    // This may involve rendering controls, data, and formatting as needed.

        //    // For example, you can use the StringWriter and HtmlTextWriter approach:
        //    StringWriter sw = new StringWriter();
        //    HtmlTextWriter hw = new HtmlTextWriter(sw);
        //    RenderControl(hw);
        //    return sw.ToString();
        //}



        //-------------------------

        //public void BindLetterGenerationData(string UserName)
        //{
        //    HttpContext context = HttpContext.Current;
        //    DataTable dt = new DataTable(UserName);
        //    try
        //    {
        //        SqlConnection objsqlConnection = new SqlConnection(Connection.con_to_DAL);
        //        objsqlConnection.Open();
        //        SqlCommand cmd = objsqlConnection.CreateCommand();
        //        cmd.CommandText = "GetLetterGenarationInfo";
        //        cmd.CommandType = System.Data.CommandType.StoredProcedure;
        //        cmd.Parameters.AddWithValue("@UserName", UserName);
        //        SqlDataAdapter sqlDataAdapter = new SqlDataAdapter(cmd);
        //        sqlDataAdapter.Fill(dt);
        //        string Date = DateTime.Now.ToString("MMMM dd, yyyy");
        //        string FullName = dt.Rows[0]["FullName"].ToString();
        //        string Email = dt.Rows[0]["Email"].ToString();
        //        string PhoneNumber = dt.Rows[0]["PhoneNumber"].ToString();
        //        string Branch = dt.Rows[0]["Branch"].ToString();
        //        string Gender = dt.Rows[0]["Gender"].ToString();
        //        StudentLetterData offerData = new StudentLetterData
        //        {
        //            Date = DateTime.Now.ToString("MMMM dd, yyyy"),
        //            FullName = FullName,
        //            Email = Email,
        //            PhoneNumber = PhoneNumber,
        //            Branch = Branch,
        //            Gender = Gender

        //        };
        //        string templatePath = Server.MapPath("StudentLetter.aspx");
        //        string templateContent = File.ReadAllText(templatePath);
        //        string letterContent = ReplacePlaceholders(templateContent, offerData);
        //        HttpResponse response = HttpContext.Current.Response;
        //        response.Clear();
        //        response.ContentType = "text/html";
        //        Response.Write(letterContent);
        //        //string virtualPath = HttpContext.Current.Request.ApplicationPath;
        //        //string tempFileName = Path.Combine(Server.MapPath(virtualPath), Guid.NewGuid().ToString() + ".html");
        //        //File.WriteAllText(tempFileName, letterContent);
        //        //Response.Redirect($"../../../LetterGenerationCan.html\"?file={HttpUtility.UrlEncode(Path.GetFileName(tempFileName))}", true);
        //        HttpContext.Current.ApplicationInstance.CompleteRequest();
        //    }
        //    catch (Exception ex)
        //    {
        //        throw new Exception(ex.Message);
        //    }
        //}
        //private string ReplacePlaceholders(string template, StudentLetterData data)
        //{
        //    string result = template
        //        .Replace("{Date}", data.Date)
        //        .Replace("[Student Name]", data.FullName)
        //        .Replace("[Email]", data.Email)
        //        .Replace("[Gender]", data.Gender)
        //        .Replace("[Branch]", data.Branch)
        //        .Replace("[Phone Number]", data.PhoneNumber);


        //    return result;
        //}
        //public class StudentLetterData
        //{
        //    public string FullName { get; set; }
        //    public string Email { get; set; }
        //    public string PhoneNumber { get; set; }
        //    public string Date { get; set; }
        //    public string Branch { get; set; }
        //    public string Gender { get; set; }

        //}


        public class StudentLetterData
        {
            // Your existing class definition
            public string FullName { get; set; }
            public string Email { get; set; }
            public string PhoneNumber { get; set; }
            public string Date { get; set; }
            public string Branch { get; set; }
            public string Gender { get; set; }
        }
        public DataTable GetLetterGenerationInfo(string UserName)
        {
            SqlConnection con = new SqlConnection(Connection.con_to_DAL);
            DataTable dataTable = new DataTable(UserName);
            SqlCommand cmd;

            try
            {
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }

                cmd = con.CreateCommand();
                cmd.CommandText = "GetLetterGenarationInfo";
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@UserName", UserName);

                SqlDataAdapter sqlDataAdapter = new SqlDataAdapter(cmd);
                sqlDataAdapter.Fill(dataTable);
            }
            catch (Exception ex)
            {
                throw new Exception(ex.Message);
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }

            return dataTable;
        }

    }
}

   