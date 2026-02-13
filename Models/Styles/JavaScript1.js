function Validate() {

    //var formData = {
    //    firstName: $("#txtFullName").val(),
    //    lastName: $("#txtUserName").val(),
    //    bal: $("#txtemailL").val(),
    //    dal: $("#phoneNumber").val()
    //};


    var fullname = $("#textFullname").val();
    var username = $("#textUsername").val();
    var email = $("#email").val();
    var phoneNumber = $("#phoneNumber").val();
    var password = $("#passwordHide").val();
    var confirmPassword = $("#confirmPassword").val();
    var dob = $("#dob").val();
    var rollNum = $("#rollNumber").val();
    var Qualification = $("#Qualification").val();
    var Branch = $("#Branch").val();
    var selectedGender = $("input[name='gender']:checked").val();



    var emailre = /^([a-zA-Z0-9_.+-])+\@(([a-zA-Z0-9-])+\.)+([a-zA-Z0-9]{2,4})+$/;
    var passwordvalidate = /^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[^a-zA-Z0-9])(?!.*\s).{8,15}$/;
    var dobDate = new Date(dob);
    var currentDate = new Date();
    var age = currentDate.getFullYear() - dobDate.getFullYear();

    var regexPattern = /^[a-zA-Z0-9]+$/;
    if (fullname === "") {
        alert("Please enter Name");
        $("#textFullname").focus();
        $("#textFullname").css("border-color", "red");
        return false;
    }
    else if (fullname.match(/\d/)) {
        alert("Please enter only characters");
        $("#textFullname").focus();
        $("#textFullname").css("border-color", "red");
        return false;
    }
    else if (fullname.match(/[``~!@#$%^&*()-+_;'',./:""<>?\|]/)) {
        alert("name cannot contain any special character");
        $("#textFullname").focus();
        $("#textFullname").css("border-color", "red");
        return false;
    }
    else if (fullname.length < 5) {
        alert("Please enter atleast 8 characters");
        $("#textFullname").focus();
        $("#textFullname").css("border-color", "red");
        return false;
    }
    else {
        $("#textFullname").css("border-color", "green");
    }
    /*    ------------------------------------*/
    if (username === "") {
        alert("Please enter username");
        $("#textUsername").focus();
        $("#textUsername").css("border-color", "red");
        return false;
    }
    else if (!username.match(/^[a-zA-Z0-9]+$/)) {
        alert("Please enter characters followed by numbers");
        $("#textUsername").focus();
        $("#textUsername").css("border-color", "red");
        return false;
    }
    else if (username.length < 5) {
        alert("Please enter atleast 5 characters above");
        $("#textUsername").focus();
        $("#textUsername").css("border-color", "red");
        return false;
    }
    else {
        $("#textUsername").css("border-color", "green");
        //}
        //  ---------------------------------------------

        if (email === "") {
            alert("Please enter an email id");
            $("#email").focus();
            $("#email").css("border-color", "red");
            return false;
        }
        else if (!(email.match(emailre))) {
            alert("Please enter a valid email id");
            $("#email").focus();
            $("#email").css("border-color", "red");
            return false;
        }
        else {
            $("#email").css("border-color", "green");
        }
        /*   --------------------------------------------------*/

        if (phoneNumber == "") {
            alert("Please enter mobile number");
            $("#phoneNumber").focus();
            $("#phoneNumber").css("border-color", "red");
            return false;
        }
        else if ((!phoneNumber.match(/^[6-9]\d{9}$/) || !phoneNumber.match(/^[0-9]{10}$/))) {
            alert("Please enter valid mobile number");
            $("#phoneNumber").focus();
            $("#phoneNumber").css("border-color", "red");
            return false;
        }
        else {
            $("#phoneNumber").css("border-color", "green");
        }

        if (password === "") {
            alert("Please enter password");
            $("#passwordHide").focus();
            $("#passwordHide").css("border-color", "red");
            return false;
        }
        else if (password.length < 8) {
            alert("length must be atleast 8 characters");
            $("#passwordHide").focus();
            $("#passwordHide").css("border-color", "red");
            return false;
        }
        else if (!password.match(passwordvalidate)) {
            alert("one uppercase letter, one numeric digit, and one special character");
            $("#passwordHide").focus();
            $("#passwordHide").css("border-color", "red");
            return false;
        }
        else {
            $("#passwordHide").css("border-color", "green");
        }


        if (confirmPassword === "") {
            alert("Confirm password is required");
            $("#confirmPassword").focus();
            $("#confirmPassword").css("border-color", "red");
            return false;
        }
        else if (confirmPassword != password) {
            alert("Passwords are not same! Retry ");
            $("#confirmPassword").focus();
            $("#confirmPassword").css("border-color", "red");
            return false;
        }
        else {
            $("#confirmPassword").css("border-color", "green");
        }



        if (dob == "") {
            alert("Please select your date of birth");
            $("#dob").focus();
            $("#dob").css("border-color", "red");
            return false;
        }
        else if (age < 18) {
            alert("You are not yet 18 years old.");
            $("#dob").focus();
            $("#dob").css("border-color", "red");
            return false;
        }
        else {
            $("#dob").css("border-color", "green");
        }


        if (rollNum === "") {
            alert("Please enter your rollNumber");
            $("#rollNumber").focus();
            $("#textFullname").css("border-color", "red");
            return false;
        }
        else if (rollNum.match(/\d/)) {
            alert("Please enter valid roll number");
            $("#rollNumber").focus();
            $("#rollNumber").css("border-color", "red");
            return false;
        }
        else {
            $("#rollNumber").css("border-color", "green");
        }


        if (Qualification === "0") {
            alert("Please select your qualification");
            $("#Qualification").focus();
            $("#Qualification").css("border-color", "red");
            return false;
        }
        else {
            $("#Qualification").css("border-color", "green");
        }
        if (Branch == "0") {
            alert("Please select your branch");
            $("#Branch").focus();
            $("#Branch").css("border-color", "red");
            return false;
        }
        else {
            $("#Branch").css("border-color", "green");
        }

        if (!selectedGender) {
            alert("Please select your gender");
            return false;
        }
        var upload = $("#fileinput")[0].files[0];
        var upload = $("#fileinput").val();
        if (upload == null || upload === "") {
            alert("Please upload a file");
            return false;
        }
        //else {
        //    alert("Registered Successfully!");
        //    return true;
        //}


        var fullname = $("#textFullname").val();
        var username = $("#textUsername").val();
        var email = $("#email").val();
        var phoneNumber = $("#phoneNumber").val();
        var password = $("#password").val();
        var confirmPassword = $("#confirmPassword").val();
        var dob = $("#dob").val();
        var rollNum = $("#rollNumber").val();
        var Qualification = $("#Qualification").val();
        var Branch = $("#Branch").val();
        var selectedGender = $("input[name='gender']:checked").val();

        $.ajax({
            type: "POST",
            url: "Demo.aspx/RegisterUser",
            //data: JSON.stringify({ fullname: fullname, username: username, email: email, phoneNumber: phoneNumber, confirmPassword: confirmPassword, dob: dob, rollNum: rollNum, Qualification: Qualification, Branch: Branch, selectedGender: selectedGender, upload: upload }),
            data: "{'fullname':'" + fullname + "','username':'" + username + "','email':'" + email + "','phoneNumber':'" + phoneNumber + "','confirmPassword':'" + confirmPassword + "','dob':'" + dob + "','rollNum':'" + rollNum + "','Qualification':'" + Qualification + "','Branch':'" + Branch + "','selectedGender':'" + selectedGender + "','upload':'" + upload + "'}",
            contentType: "application/json; charset=utf-8",
            dataType: "Json",
            success: function (response) {
                if (response.d = "success") {
                    alert("Registration successful!");
                }
                else {
                    alert("Registration failed.");
                }
            },
            error: function (ERROR) {


                //if (ERROR.d === "error") {
                alert("An error occurred while processing the registration.");

                // }
            }
        });


    }
    //mobile number validation
    function validatefun(evt) {
        var charcode = (evt.which) ? evt.which : evt.keyCode;
        if (charcode > 31 && (charcode < 48 || charcode > 57)) {
            evt.preventDefault();
        }
        return true;
    }
    /////////
    //hide and show password
    $(document).ready(function () {

        $('#showPass').on('click', function () {
            var passInput = $("#password");

            if (passInput.attr('type') === 'password') {
                passInput.attr('type', 'text');
            } else {
                passInput.attr('type', 'password');
            }
        })
    })

    $(document).ready(function () {
        $("#ShowConfimpassword").on('click', function () {
            var confirmPassword = $("#confirmPassword");
            if (confirmPassword.attr('type') === "password") {
                confirmPassword.attr('type', 'text');
            } else {
                confirmPassword.attr('type', 'password');
            }
        })
    })
}
//////////

