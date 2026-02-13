<%@ Page Title="" Language="C#" MasterPageFile="~/Views/StudentDashBoardMaster.Master" AutoEventWireup="true" CodeBehind="StudentDB_ContactUs.aspx.cs" Inherits="AMS.Views.StudentDB_ContactUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="../Models/Styles/StudentDB_ContactUs.css" rel="stylesheet" />

    <!-- Boxicons CSS -->
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet' />


</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%-- ---------header----------%>

    <div class="helpdesk">
        <h3 class="hd">HELP DESK</h3>
    </div>
    <div class="box">
        <div class="right">
            <h3 class="r">HOD Contact Details</h3>
            <ul class="show">
                <li class="s">
                    <a href="#">
                       <i id="icon" class='bx bxs-phone-call'></i>
                        <span class="links">+ 91 9864345589</span>
                    </a>
                </li>
                <li class="s">
                    <a href="#">
                        <i id="icon1" class='bx bxs-envelope'></i>
                        <span class="links_top">HOD_eee3@gmail.com</span>
                    </a>
                </li>
            </ul>
        </div>
        <div class="left">
            <h3 class="r">Technical Contact Details</h3>
            <ul class="show">
                <li class="s">
                    <a href="#">
                       <i id="icon2" class='bx bxs-phone-call'></i>
                        <span class="links">+ 91 9100793608</span>
                    </a>
                </li>
                <li class="s">
                    <a href="#">
                        <i id="icon3" class='bx bxs-envelope'></i>
                        <span class="links_top">AdminPRP3@gmail.com</span>
                    </a>
                </li>
            </ul>
        </div>
    </div>



</asp:Content>
