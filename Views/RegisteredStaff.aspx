<%@ Page Title="" Language="C#" MasterPageFile="~/Views/DashBoardMaster.Master" AutoEventWireup="true" CodeBehind="RegisteredStaff.aspx.cs" Inherits="AMS.Views.RegisteredStaff" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>

    <!-- Include DataTables CSS and JS -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.10.24/css/jquery.dataTables.css">

    <script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.js"></script>

    <script src="../Models/Scripts/RegisteredStaff.js"></script>

    <link href="../Models/Styles/RegisteredStaff.css" rel="stylesheet" />

    <!-- Boxicons CSS -->
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet' />



</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="datatable">
        <div class="summary">
            <h4 class="summ">Registered staff summary</h4>
        </div>

        <table id="ListOfStaff" class="display">
            <thead>
                <tr>
                    <th>FullName</th>
                    <th>UserName</th>
                    <th>Email</th>
                    <th>PhoneNumber</th>
                    <th>DOB</th>
                    <th>Branch</th>
                    <th>City</th>
                    <th>Pincode</th>
                    <th>Password</th>
                    <th>Gender</th>
                    <th>ProfilePicture</th>
                </tr>
            </thead>
            <tbody>
                <!-- Data will be populated dynamically -->
            </tbody>
        </table>
    </div>
</asp:Content>
