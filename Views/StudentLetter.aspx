<%@ Page Title="" Language="C#" MasterPageFile="~/Views/StudentDashBoardMaster.Master" AutoEventWireup="true" CodeBehind="StudentLetter.aspx.cs" Inherits="AMS.Views.StudentLetter" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        body {
            font-family: Arial, sans-serif;
            line-height: 1.6;
        }

        .containers {
            max-width: 700px;
            margin: auto;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 10px 10px 10px 10px #ccc;
            margin-right: 150px;
            margin-top: 100px;
        }

        .letter {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            border: 1px solid #ccc;
            background-color: #f9f9f9;
        }

        .headerletter {
            text-align: center;
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 20px;
            color: white;
            top: 15px;
            width: 100%;
            height: 100px;
            background-color: #071556
        }

        .contentletter {
            margin-bottom: 20px;
            color: #555;
        }

        .footerletter {
            text-align: center;
            font-style: italic;
            color:white;
            width: 100%;
            height: 80px;
            background-color: #071556
        }

        .btns {
            background-color: #022f2f;
            padding: 10px;
            font-size: 15px;
            color: white;
            margin-left: 300px;
            margin-top: 100px;
            margin-bottom: 50px;
            border-radius:5px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%--   <form id="form1" runat="server">--%>
    <div class="containers">
        <div class="letter" runat="server" id="letterGenerationpdf">
            <div class="headerletter">Attendance Letter</div>
            <div class="contentletter">
                <p>
                    Dear
                        <asp:Label ID="studentName" runat="server">[Student Name]</asp:Label>,
                </p>
                <p>We hope this letter finds you well. As part of our attendance management system, we have reviewed your attendance record. Below are the details:</p>
                <ul>
                    <li><strong>Branch:</strong>
                        <asp:Label ID="branch" runat="server">[Branch]</asp:Label></li>
                    <li><strong>Email:</strong>
                        <asp:Label ID="email" runat="server">[Email]</asp:Label></li>
                    <li><strong>Phone Number:</strong>
                        <asp:Label ID="phoneNumber" runat="server">[Phone Number]</asp:Label></li>
                    <%--<li><strong>Percentage:</strong>
                        <asp:Label ID="percentage" runat="server">[Percentage]</asp:Label></li>--%>
                    <li><strong>Gender:</strong>
                        <asp:Label ID="gender" runat="server">[Gender]</asp:Label></li>
                </ul>
                <p>Your commitment to maintaining good attendance is commendable. It plays a crucial role in your academic success. If you have any concerns or questions regarding your attendance, please feel free to contact us.</p>
                <p>Thank you for your cooperation and dedication to your studies. Keep up the good work!</p>
            </div>
            <div class="footerletter">
                Best Regards,<br />
               <%-- [Your Institution Name]--%>
               Principal and Head of the department
            </div>
        </div>
        <div class="btnletter">
            <asp:Button runat="server" ID="btnDownloadpdf" Text="Download" OnClick="btnDownloadpdf_Click" CssClass="btns" />
           <%-- <asp:Button runat="server" Text="Button"></asp:Button>--%>
        </div>
    </div>
    <%--  </form>--%>
</asp:Content>
