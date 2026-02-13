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


