<%@ Page Title="" Language="C#" MasterPageFile="~/Views/DashBoardMaster.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="AMS.Views.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <%---------------scripts-------------%>

    <script src="../Models/Scripts/CDN.js"></script>

    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.10.24/css/jquery.dataTables.css">

    <script type="text/javascript" charset="utf8" src="https://cdn.datatables.net/1.10.24/js/jquery.dataTables.js"></script>

    <script src="../Models/Scripts/AdminDashboard.js"></script>

     <!-- Boxicons CSS -->
  <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet' />

    <link href="../Models/Styles/AdminDashboard.css" rel="stylesheet" />

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%-----------------body---------------%>

    <%----------------hidden--------------%>
    <section class="section">
        <div class="welcome">
            <%--//<span class="close" id="close-button" ">&times;</span>--%>
            <%-- <img class="close" src="../Models/Images/dashboard.png" width="20" height="20" onclick="return closes()" />--%>
            <p class="close"><i class='bx bx-x' onclick="return closes()"></i></p>
            <h1 class="w">WELCOME TO ATTENDANCE MANAGEMENT SYSTEM</h1>
            <p class="aim1">Consistence Attendance</p>
            <p class="aim2">leads to the </p>
            <p class="aim3">Academic Excellance </p>
        </div>
    </section>

    <%---------------all records summary------------------------%>
    <section class="section_1">
        <div class="all">

            <div class="all_Records">
              
                <div class="side1">

                    <h1 class="s1">Registered students</h1>
                    <h1 class="s2" id="txtstudent"></h1>
                    <a class="mi1" href="RegisteredStudentDB.aspx">More info</a>
                    <p class="l1"><i class='bx bxs-right-arrow-circle'></i></p>


                </div>
                <div class="side2">

                    <h1 class="s1">Registered staff</h1>
                    <h1 class="s2" id="txtstaff"></h1>
                    <a class="mi1" href="RegisteredStaff.aspx">More info</a>
                    <p class="l1"><i class='bx bxs-right-arrow-circle'></i></p>
                </div>

            </div>
            <div class="all_Records1">
                <div class="side3">
                    <h1 class="s3">Present Today</h1>
                    <h1 class="s2">721</h1>
                    <h1 class="s3">--------------------------</h1>
                    <h1 class="s3">Out Today</h1>
                    <h1 class="s2">721</h1>
                    <a class="mi" href="#">More info</a>
                    <p class="l1_1"><i class='bx bxs-right-arrow-circle'></i></p>
                </div>
                <div class="side4">
                    <h1 class="s3">Total registered Devices</h1>
                    <h1 class="s4">721</h1>
                    <h1 class="s3">------------------------------------</h1>
                    <div class="flex">
                        <h1 class="s3">Tablet</h1>
                        <h1 class="s3">Desktop</h1>

                    </div>
                    <div class="flex">
                        <h1 class="s4">721</h1>
                        <h1 class="s4">721</h1>
                    </div>
                    <a class="mi" href="#">More info</a>
                    <p class="l1_1"><i class='bx bxs-right-arrow-circle'></i></p>
                </div>
            </div>
        </div>
    </section>


</asp:Content>
