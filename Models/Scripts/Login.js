function Validate() {
    var username = $("#name").val();
    var password = $("#Password").val();
    /* ------Username------*/
    if (username === "") {
        alert("please enter user name");
        $("#Username").focus();
        $("#Username").css("border-color", "red");
        return false;
    }
    
    else {
        $("#Username").css("border-color", "green");
    }
    /*-------password------*/
    if (password == "") {
        alert("please enter password");
        $("#Password").focus();
        $("#Password").css("border-color", "red");
        return false;
    }
    else {
        $("#Username").css("border-color", "green");
    }
    
    /*----------Login ajax------------*/

    var data = {};
    data.username = username;
    data.password = password;
   

    $.ajax({
        type: "POST",
        url: "Login.aspx/GetLogin",
        data: JSON.stringify({ data: data }),
        datatype: "JSON",
        contentType: "application/Json",
        success: function (res) {
            var obj = JSON.parse(res.d);
            var ObjLength = Object.keys(obj).length;
            if (ObjLength != 1) {
                if (obj['Table'][0].Role_Id == 1) {
                    if (obj['Table1'][0].FLAG == 1) {
                        alert(obj['Table1'][0].MSG);
                        var form = $("#form");
                        form[0].reset();
                        window.location = "AdminDashboard.aspx";
                        /*Response.Write("Admin/Staff");*/
                    }

                }
                else {
                    alert(obj['Table1'][0].MSG);
                    window.location = "StudentDashBoard.aspx";
                    var form = $("#form");
                    form[0].reset();
                   /* Response.Write("User ");*/
                }
            }
                else {
                    alert(obj[0].MSG);
                    
                }
            

        },
        error: function (err) {
            alert(err);
        }
    });

}

