<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="filehandler.aspx.cs" Inherits="AMS.Views.filehandler" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="../Models/Scripts/filehandler.js"></script>
</head>
<body>
    <form id="form">
        <input type="file" id="fileInput" />
        <button onclick="uploadFile()">Upload File</button>
    </form>
</body>
</html>
