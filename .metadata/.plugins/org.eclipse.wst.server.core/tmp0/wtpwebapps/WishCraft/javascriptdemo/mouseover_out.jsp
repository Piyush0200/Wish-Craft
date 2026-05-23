<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Over and Out</title>
<script>

function changeImage()
{
	//alert("Hello JavaScript")
   let im= document.getElementById('img1')
   //console.log(im)
   im.src="/MapMyService/images/logo1.jpg"
}

function changeImage1()
{
	//alert("Hello JavaScript")
   let im= document.getElementById('img1')
   //console.log(im)
   im.src="/MapMyService/images/founder.jpg"
}

</script>
</head>
<body>
<img id="img1" alt="..." src="/MapMyService/images/logo1.jpg" 
style="width: 200px; height: 200px;" onmouseover="changeImage()" onmouseout="changeImage1()">
</body>
</html>





<!-- 
//JAVASCRIPT
//javascript is a client side scripting.
//we use javascript for DOM manipulation (Document object model)
//DOM Provide interface for programming (javascript)
//javascript is used for client side validation.
//It is use for dynamic programming.
//Javascript is a case sensitive language.
//There is no datatype in javascript.
//let,const,var to declare a variable.
//let- local variable
//const- constant
//var- Global variable 
//we do event handling -->