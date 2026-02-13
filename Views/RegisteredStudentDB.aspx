<%@ Page Title="" Language="C#" MasterPageFile="~/Views/DashBoardMaster.Master" AutoEventWireup="true" CodeBehind="RegisteredStudentDB.aspx.cs" Inherits="AMS.Views.RegisteredStudentDB" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <%-------------scripts---------------%>


    <link href="../../Models/Styles/RegiusteredStudentDB.css" rel="stylesheet" />
    <!-- Include jQuery from CDN -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <!-- Include DataTables CSS from CDN -->
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.10.24/css/jquery.dataTables.min.css" />

    <!-- Include DataTables JS from CDN -->
    <script src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.min.js"></script>
    <script src="../Models/Scripts/RegisteredStudentDB.js"></script>

    <!-- Boxicons CSS -->
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet' />


</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%--<div class="tableSet">
            <table class="registeredStudent_data" id="ListOfStudents"></table>
        </div>--%>
    <div class="studentdatatable">
        <div class="summary">
            <h4 class="summ">Registered students summary</h4>
        </div>
        <table id="ListOfStudent">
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
