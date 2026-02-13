<%@ Page Title="" Language="C#" MasterPageFile="~/Views/DashBoardMaster.Master" AutoEventWireup="true" CodeBehind="AttendanceSheet.aspx.cs" Inherits="AMS.Views.AttendanceSheet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <%-----------------scripts-------------%>
   <%-- <script src="../Models/Scripts/CDN.js"></script>--%>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="../Models/Scripts/AttendanceSheet.js"></script>
    <link href="../Models/Styles/AttendanceSheet.css" rel="stylesheet" />

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


     <%-----------------body-------------%>

    <div class="calendar"> <%--style="color:black;margin-left:400px;"--%>
       <div class="header">
           <span id="prevMonth">&#9665;</span>
           <span id="currentMonth">November 2023</span>
           <span id="nextMonth">&#9655;</span>
       </div>
       <div class="days">
           <div class="day">Sun</div>
           <div class="day" >Mon</div>
           <div class="day" >Tue</div>
           <div class="day" >Wed</div>
           <div class="day" >Thu</div>
           <div class="day" >Fri</div>
           <div class="day" >Sat</div>
       </div>
       <div class="days" id="calendarDays"></div>
   
   </div>



</asp:Content>
