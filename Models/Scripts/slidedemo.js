$(document).ready(function () {
    $("#slideButton").click(function () {
        var contentWidth = $("#content").width();
        var targetLeft = parseInt($("#content").css('left'), 10) === 0 ? -contentWidth / 2 : 0;

        $("#content").animate({
            left: targetLeft
        }, 300);
    });
});
