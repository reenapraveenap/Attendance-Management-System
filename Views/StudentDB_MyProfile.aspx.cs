using AMSBAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AMS.Views
{
    public partial class StudentDB_MyProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string UserName = Session["UserName"].ToString();
            //string password = Session["Password"].ToString();
            //Response.Write("   userid  :" + UserName + "   ");
            //Response.Write("   Password  :" + password + "   ");
            Label lblUser = Master.FindControl("user") as Label;
            if (lblUser != null)
            {
                lblUser.Text = UserName;
                lblUser.ForeColor = System.Drawing.Color.White;
              
            }

            GetStudentInformation(lblUser);
        }
        public void GetStudentInformation(Label lblUser)
        {
            StudentDB_MyProfileBAL studentDB_MyProfileBAL = new StudentDB_MyProfileBAL();
            DataTable dataTable = studentDB_MyProfileBAL.GetStudentInformation(lblUser.Text);
            lblName.Text = dataTable.Rows[0]["FullName"].ToString();
            lblEmail.Text = dataTable.Rows[0]["Email"].ToString();
            lblPhoneNumber.Text = dataTable.Rows[0]["PhoneNumber"].ToString();
            lblDOB.Text = dataTable.Rows[0]["DOB"].ToString();
            lblBranch.Text = dataTable.Rows[0]["Branch"].ToString();
            lblCity.Text = dataTable.Rows[0]["City"].ToString();
            lblPinCode.Text = dataTable.Rows[0]["Pincode"].ToString();
            lblGender.Text = dataTable.Rows[0]["Gender"].ToString();
            

        }
    }
}