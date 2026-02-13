<%@ Page Title="" Language="C#" MasterPageFile="~/Views/StudentDashBoardMaster.Master" AutoEventWireup="true" CodeBehind="StudentDB_TimeSheet.aspx.cs" Inherits="AMS.Views.StudentDB_TimeSheet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="../Models/Scripts/CDN.js"></script>

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.7.1/jquery.min.js"></script>

    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>

    <link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">

    <script src="js/jquery-ui-datepicker.min.js"></script>

    <link href="../Models/Styles/StudentDB_TimeSheet.css" rel="stylesheet" />

    <script src="../Models/Scripts/StudentDB_TimeSheet.js"></script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

      <div id="calendar"></div>

</asp:Content>
