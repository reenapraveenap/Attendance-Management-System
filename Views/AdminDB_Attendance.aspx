<%@ Page Title="" Language="C#" MasterPageFile="~/Views/DashBoardMaster.Master" AutoEventWireup="true" CodeBehind="AdminDB_Attendance.aspx.cs" Inherits="AMS.Views.AdminDB_Attendance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="../Models/Scripts/CDN.js"></script>
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.10.24/css/jquery.dataTables.css">
    <script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.js"></script>

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.7.1/jquery.min.js"></script>

    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

    <link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">

    <script src="js/jquery-ui-datepicker.min.js"></script>

    <link href="../Models/Styles/AdminDB_Attendance.css" rel="stylesheet" />

    <script src="../Models/Scripts/AdminDB_Attendance.js"></script>

    <!-- Boxicons CSS -->
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet' />


</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%-- <form runat="server">--%>


    <div class="button_container">
        <div class="month">
            <h3 class="m">Monthly Attendance Release</h3>
        </div>
        <input type="button" id="btnRelease" value="Release Attendance" />

    </div>


    <div id="calendar"></div>

    <%-- </form>--%>
</asp:Content>
