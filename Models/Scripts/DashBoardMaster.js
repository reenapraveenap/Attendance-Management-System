

function Validate() {
    $(".sidebar").toggle();

    //// Check if the DataTable is initialized
    //if (table && $.fn.dataTable.isDataTable('#ListOfStaff')) {
    //    console.log("DataTable is initialized");

    //    // Move DataTable to the left
    //    $('#ListOfStaff_wrapper').css('margin-left', '50px'); // Adjust the value as needed
    //} else {
    //    console.error("DataTable not properly initialized.");
    //}
}

$(function () {
    $("#LogOut_Btn").click(function () {

        $.ajax({
            type: "POST",
            url: "AdminDashboard.aspx/LogOut_Session",
            contentType: "application/json; charset=utf-8", 
            dataType: 'json', 
            data: {},
            success: function (data) {
                localStorage.setItem('sessionEnded', 'true');
                window.location = "Home.aspx";

            },
            error: function () {
                alert("error ");
            }
        })
    });
});