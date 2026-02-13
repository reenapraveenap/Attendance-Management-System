
function submit() {
    $(".section").fadeIn();
    $(".logo").css("filter", "blur(2px)");
    $(".sidebar-content").css("filter", "blur(2px)");
    $(".all").css("pointer-events", "none");
    $(".footer").css("filter", "blur(2px)");
    $(".published").css("filter", "blur(2px)");
    $("body").css("position", "initial");

}

function closes() {
    $(".section").fadeOut();
    $(".logo").css("filter", "blur(0px)");
    $(".sidebar-content").css("filter", "blur(0px)");
    $(".all").css("pointer-events", "auto");
    $(".footer").css("filter", "blur(0px)");
    $(".published").css("filter", "blur(0px)");


}

//    $(".Read_More").click(function () {
//        $(".section").fadeIn();
//        $(".logo").css("filter", "blur(2px)");
//        $(".all").css("filter", "blur(2px)");
//        $(".footer").css("filter", "blur(2px)");
//        $(".published").css("filter", "blur(2px)");

//        $("body").css("position", "initial");



//    });
//});


$(document).ready(function () {
    $.ajax({
        type: "POST",
        url: "AdminDashboard.aspx/GetCount",
        dataType: "JSON",
        contentType: "application/json",
        success: function (response) {
            var data = JSON.parse(response.d);
            if (data != null && data != "") {
                $("#txtstudent").text(data['Table'][0].student_count);
                $("#txtstaff").text(data['Table1'][0].staff_count);
            }
            else {
                alert("no data found");
            }

        },
        error: function () {
            alert("error");
        }
    });
})