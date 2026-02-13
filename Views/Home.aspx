<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="AMS.Views.Home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Home</title>
    <link href="../Models/Styles/Home.css" rel="stylesheet" />

</head>
<%-- -------header---------%>
<body>
    <div class="header">
        <div class="name">
            <p>Attendance Mangement System</p>
        </div>
        <ul class="top_middle">
            <li class="top"><a href="#">Home</a></li>
            <li class="top"><a href="#">About</a></li>
            <li class="top"><a href="#">Contact Us</a></li>
        </ul>
        <ul class="top_left">
            <li class="top">
                <button type="button"><a href="Registration.aspx" style="color: black;">Sign up</a></button></li>
            <li class="top">
                <button type="button"><a href="Login.aspx" style="color: black;">Login</a></button></li>
        </ul>
    </div>

    <%----------section 1---------%>

    <section class="section_1">
        <div class="content">
            <h2 class="c1">Attendance Mangement</h2>
            <p class="c2">Maintaining the attendance of the student on the daily basis.</p>
            <p class="c3">Having a right and continuous performance management system helps an
                <br />
                organization to convert, monitor, provide feedback and course correct, strategize<br />
                the long-term objectives and its execution.</p>
        </div>
    </section>
    <%-------------section 2------------%>
    <section class="section_2">
        <div class="about">
            <h1>About Us</h1>
        </div>
        <div class="side">
            <div class="video">
                <%--   <video autoplay loop muted plays-inline src="Video/Home.mp4" width="500" height="300" </video>--%>
                   <video autoplay loop muted plays-inline src="../Models/Video/Home.mp4" controls="controls"  width="500" height="300" />
            </div>
        

            <div class="why">
                <h1 class="w1">Why Attend daily</h1>
                <p class="w2">Managing attendance is a challenge which involves<br />
                    a balancing act between the needs of the students and those of<br />
                    the colleges. To complicate matters, there are often non-health<br />
                    -related contributory factors involved, such as low morale as a<br />
                    result of workplace or domestic problems.</p>
            </div>
        </div>
    </section>
    <%---------section 3----------%>
    <section class="section_3">
        <div class="Review">
            <div class="Our-vision">
                <h1 class="v">Our Vision</h1>
                <p class="m">An attendance management system tracks employee working hours, login time, departures, breaks, and time off in order to prevent employee time theft. Employee attendance is managed in various ways, from punch cards to spreadsheets to biometric devices and automated attendance management systems.</p>
            </div>
            <div class="Our-Mission">
                <h1 class="v">Our Mission</h1>
                <p class="m">The face recognition attendance system provides a smooth and hygienic experience for employees. It promotes a safe and contactless environment. An automatic face recognition attendance system helps to easily generate attendance reports. It also helps to analyze data.</p>
            </div>
        </div>
    </section>
    <%-- --------footer----------%>
    <section class="section_3">
        <div class="footer">
            <div class="f_head">
                <h2>Attendance</h2>
            </div>
            <ul class="f_right">
                <li class="f2">
                    <h2>The University</h2>
                </li>
                <li class="f1">Academic schools</li>
                <li class="f1">Technology</li>
                <li class="f1">Careers</li>
                <li class="f1">About us</li>
            </ul>
            <ul class="f_middle">
                <li class="f2">
                    <h2>Our facilities</h2>
                </li>
                <li class="f1">Libraries</li>
                <li class="f1">Conferences</li>
                <li class="f1">Contact Us</li>
                <li class="f1">Research Equipment</li>
                <li class="f1">Privacy Policy</li>
                <li class="f1">Terms of Services</li>
            </ul>
            <ul class="f_left">
                <li class="f2">
                    <h2>Attendance</h2>
                </li>
                <li class="f1">Time and Attendance</li>
                <li class="f1">Time off Management</li>
                <li class="f1">Biometric vs App Attendance</li>
                <li class="f1">Time Clock App for small business</li>
                <li class="f1">Public information</li>
            </ul>
        </div>
    </section>
    <%-------final-------%>
    <div class="published">
        <div class="pub">
            <p>2023 Attendance Mangement System. All rights reserved</p>
        </div>
        <div class="pub1">
            <p>Contact: info@prp.com</p>
        </div>
    </div>


</body>
</html>
