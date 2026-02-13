function Session() {
    $.ajax({
        type: "POST",
        url: "StudentDashBoardMaster.master/LogOut_Session",
        contentType: "application/json; charset=utf-8",
        dataType: 'json',
        success: function (data) {
            localStorage.setItem('sessionEnded', 'true');
            window.location = "Login.aspx";
        },
        error: function () {
            alert("Error occurred during logout");
        }
    });
}
