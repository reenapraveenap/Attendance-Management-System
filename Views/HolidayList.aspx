<%@ Page Title="" Language="C#" MasterPageFile="~/Views/StudentDashBoardMaster.Master" AutoEventWireup="true" CodeBehind="HolidayList.aspx.cs" Inherits="AMS.Views.HolidayList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>

    <!-- Include DataTables CSS and JS -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.10.24/css/jquery.dataTables.css">

    <script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.js"></script>

    <link href="../Models/Styles/HolidayList.css" rel="stylesheet" />

    <script src="../Models/Scripts/HolidayList.js"></script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="datatable">
        <div class="summary">
            <h4 class="summ">Holidays List</h4>
        </div>

        <table id="ListOfHolidays" class="display">
            <thead>
                <tr>
                    <th>SL.No</th>
                    <th>Occasion</th>
                    <th>Day</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                <!-- Data will be populated dynamically -->
            </tbody>
        </table>
    </div>

</asp:Content>
