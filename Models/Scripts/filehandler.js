function uploadFile() {
 
        var formData = new FormData();
    formData.append('file', $("#fileInput")[0].files[0]);

        $.ajax({
            url: 'Handler1.ashx/uploadfile' , 
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            success: function (response) {
                alert("File uploaded successfully.");
                var form = $("#form");
                form[0].reset();
            },
            error: function (error) {
                alert('Error uploading file: ' + error.statusText);
            }
        });
    }

