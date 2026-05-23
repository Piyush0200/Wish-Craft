<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Animation</title>
<script>

const imageArray=["img1.jpg", "img2.jpg", "img4.jpg"]
let index=0

function changeImage()
{
	//let im=document.getElementById('img1')
	//im.src=
		let path="/MapMyService/images/"
		document.getElementById('img1').src=path+imageArray[index]
	    index++
	    if(index>2)
	    	index=0
}
setInterval(changeImage,1000);
//changeImage -> Call back function as a parameter
	
</script>
</head>
<body>
<img id="img1" alt="..." src="/MapMyService/images/founder.jpg" style="width: 200px; height: 200px;">
</body>
</html>