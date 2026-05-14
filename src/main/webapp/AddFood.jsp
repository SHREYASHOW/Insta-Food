<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:include page="Nav.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ADDING FOOD</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>

<script>
function validateForm() {
    var fid = document.f1.fid.value.trim();
    var fname = document.f1.fname.value.trim();
    var price = document.f1.price.value.trim();

    var isValid = true;

    if (fid.length < 1) {
        document.getElementById("hfid").innerText = "Food ID can't be blank";
        isValid = false;
    } else {
        document.getElementById("hfid").innerText = "";
    }

    if (fname.length < 1) {
        document.getElementById("hfname").innerText = "Food name can't be blank";
        isValid = false;
    } else {
        document.getElementById("hfname").innerText = "";
    }

    if (price.length < 1) {
        document.getElementById("hprice").innerText = "Price can't be blank";
        isValid = false;
    } else {
        document.getElementById("hprice").innerText = "";
    }

    return isValid;
}
</script>
</head>
<body>
<div style="width:30%;margin:50px auto;">
<form name="f1" action="FoodAddServe" method="post" onsubmit="return validateForm()">
    <h2 class="text-primary">ADD FOOD FORM</h2>

    <input type="text" class="form-control" name="fid" placeholder="ENTER THE FOOD ID"/>
    <h6 id="hfid" class="text-danger"></h6>

    <input type="text" class="form-control" name="fname" placeholder="ENTER THE FOOD NAME"/>
    <h6 id="hfname" class="text-danger"></h6>

    <input type="text" class="form-control" name="price" placeholder="ENTER THE FOOD PRICE"/>
    <h6 id="hprice" class="text-danger"></h6>

    <input type="submit" class="btn btn-outline-primary mt-3" value="ADD"/>
</form>
</div>
</body>
</html>
