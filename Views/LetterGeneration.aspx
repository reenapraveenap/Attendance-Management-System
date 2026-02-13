<%@ Page Title="" Language="C#" MasterPageFile="~/Views/StudentDashBoardMaster.Master" AutoEventWireup="true" CodeBehind="LetterGeneration.aspx.cs" Inherits="AMS.Views.LetterGeneration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

   <%-- <style>
     body {
         font-family: Arial, sans-serif;
         line-height: 1.6;
     }

     .container {
         max-width: 700px;
         margin: auto;
         background-color: #fff;
         border-radius: 8px;
         box-shadow: 10px 10px 10px 10px #ccc;
         position: relative;
         left: 200px;
         top: 200px;
         bottom: 200px;
     }
        .letter {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #ccc;
            background-color: #f9f9f9;
        }
        .header {
         text-align: center;
         font-size: 32px;
         font-weight: bold;
         margin-bottom: 20px;
         color: #333;
         position: relative;
         top: 15px;
     }

     .content {
         margin-bottom: 20px;
         color: #555;
     }

     .footer {
         text-align: center;
         font-style: italic;
         color: #777;
     }
 </style>--%>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

  <%--  <div class="container">
        <div class="letter">
            <div class="header">Attendance Letter</div>
            <div class="content">
                <p>Dear <span id="studentName">[Student Name]</span>,</p>
                <p>We hope this letter finds you well. As part of our attendance management system, we have reviewed your attendance record. Below are the details:</p>
                <ul>
                    <li><strong>Branch:</strong> <span id="branch">[Branch]</span></li>
                    <li><strong>Email:</strong> <span id="email">[Email]</span></li>
                    <li><strong>Phone Number:</strong> <span id="phoneNumber">[Phone Number]</span></li>
                    <li><strong>Percentage:</strong> <span id="percentage">[Percentage]</span></li>
                    <li><strong>Gender:</strong> <span id="gender">[Gender]</span></li>
                </ul>
                <p>Your commitment to maintaining good attendance is commendable. It plays a crucial role in your academic success. If you have any concerns or questions regarding your attendance, please feel free to contact us.</p>
                <p>Thank you for your cooperation and dedication to your studies. Keep up the good work!</p>
            </div>
            <div class="footer">
                Best Regards,<br>
                [Your Institution Name]
            </div>
        </div>
        <div class="footer">
            <p><span style="color: red;">{StudentName}</span></p>
            <p>{College Address}</p>
        </div>
    </div>--%>



</asp:Content>
