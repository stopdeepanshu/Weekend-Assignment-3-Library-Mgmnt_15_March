<%@ page language="java" import="org.insurance.dto.UserDTO"%>
<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags"%>

<%
    UserDTO user = (UserDTO) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("errorPage.jsp");
        return;
    }

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>

<title></title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>

<style>
body {
	background: linear-gradient(135deg, #dbeafe, #f0f9ff);
	min-height: 100vh;
	padding-top: 40px;
	font-family: 'Segoe UI', sans-serif;
}

/* Glass Card */
.claim-card {
	max-width: 600px;
	margin: auto;
	border-radius: 20px;
	padding: 20px;
	background: rgba(255, 255, 255, 0.75);
	backdrop-filter: blur(10px);
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
	border: none;
}

/* Header */
.card-header-soft {
	text-align: center;
	font-size: 22px;
	font-weight: 600;
	color: #2563eb;
	margin-bottom: 15px;
}

/* Inputs */
.form-control {
	border-radius: 10px;
	border: 1px solid #dbeafe;
	padding: 10px;
	transition: 0.3s;
}

.form-control:focus {
	border-color: #93c5fd;
	box-shadow: 0 0 8px rgba(147, 197, 253, 0.5);
}

/* Buttons */
.btn-soft {
	background: #60a5fa;
	color: white;
	border-radius: 10px;
	font-weight: 500;
	transition: 0.3s;
}

.btn-soft:hover {
	background: #3b82f6;
}

/* Error */
.field-error {
	color: #ef4444;
	font-size: 13px;
}
</style>

</head>

<body>

	<div class="claim-card">

		<div class="card-header-soft">Create / Edit Claim</div>

		<input type="hidden" id="id">

		<s:actionmessage />

		<div id="claimNumberDiv" class="mb-3">
			<label>Claim Number</label> <input type="text" id="claimNumber"
				class="form-control" readonly>
		</div>

		<div class="mb-3">
			<label>Accident Date</label> <input type="text" id="accidentDate"
				class="form-control">
			<div class="field-error" id="accidentDateError"></div>
		</div>

		<div ID=""></div>

		<div class="mb-3">
			<label>Accident Address</label> <input type="text"
				id="accidentAddress" class="form-control">
			<div class="field-error" id="accidentAddressError"></div>
		</div>

		<div class="mb-3">
			<label>Claimant Name</label> <input type="text" id="claimantName"
				class="form-control">
			<div class="field-error" id="claimantNameError"></div>
		</div>

		<div class="mb-3">
			<label>Claimant DOB</label> <input type="date" id="claimantDob"
				class="form-control">
			<div class="field-error" id="claimantDobError"></div>
		</div>

		<div class="d-flex gap-2">
			<button type="button" id="saveBtn" class="btn btn-soft w-50"
				onclick="saveOrUpdate()">Save</button>


			<a href="claimList.jsp" class="btn btn-light w-50">Back</a>
		</div>

		<div id="msg" class="text-center mt-3"></div>

	</div>

	<script>

$(document).ready(function() {

    $("#accidentDate").datepicker({
        dateFormat: "yy-mm-dd",
        maxDate: 0
    });

    const params = new URLSearchParams(window.location.search);
    const id = params.get("id");

    if (id) {
    	$("#saveBtn").text("Update");		
    	  $("#claimNumberDiv").show(); 
        loadClaim(id);
    }else{
        $("#claimNumberDiv").hide();   
        $("#saveBtn").text("Save");

    }
});

function loadClaim(id) {

    $.ajax({
        url: "<%=contextPath%>/getClaimById.action",
        type: "GET",
        dataType: "json",
        data: { id: id },

        success: function(c) {

            $("#id").val(c.id);
            $("#claimNumber").val(c.claimNumber);
            $("#accidentAddress").val(c.accidentAddress);
            $("#claimantName").val(c.claimantName);

            if (c.accidentDate)
                $("#accidentDate").val(c.accidentDate.split("T")[0]);

            if (c.claimantDob)
                $("#claimantDob").val(c.claimantDob.split("T")[0]);
        }
    });
}

function clearErrors() {
    $(".field-error").text("");
}

function saveOrUpdate() {
    let id = $("#id").val();

    let url = id 
    
        ? "<%=contextPath%>/updateClaim.action"
        : "<%=contextPath%>/saveClaim.action";

    $("#saveBtn").prop("disabled", true);

    $.ajax({
        url: url,
        type: "POST",

        data: {
            "claim.id": id,
            "claim.claimNumber": $("#claimNumber").val(),
            "claim.accidentAddress": $("#accidentAddress").val(),
            "claim.accidentDate": $("#accidentDate").val(),
            "claim.claimantName": $("#claimantName").val(),
            "claim.claimantDob": $("#claimantDob").val()
        },

        success: function(res) {

            clearErrors();

            if (!res.response.success) {

                $("#saveBtn").prop("disabled", false);

                let errors = res.fieldErrors;

                for (let field in errors) {

                    let fieldName = field.split(".")[1];
                    $("#" + fieldName + "Error").text(errors[field][0]);
                }

            } else {
            	if(id){
            		 $("#msg")
                     .removeClass("text-danger") //makes the colore red
                     .addClass("text-success fw-bold") // makes the color green and bold
                     .text("Claim updated successfully!");}
            	else{
            	 $("#msg")
            	 
            	 
                 .removeClass("text-danger")
                 .addClass("text-success fw-bold")
                 .text("Claim saved successfully!");
            	}
				  setTimeout(function() {
                        window.location = "claimList.jsp";
                  }, 1000);               	

            }
        },

        error: function() {
            $("#saveBtn").prop("disabled", false);
            alert("Something went wrong!");
        }
    });
}

</script>

</body>
</html>