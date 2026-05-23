<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ShowHide</title>
<script>
function showCollege()
{
	let d1=document.getElementById('collegeDiv')
	d1.style.display="block"
}
function hideCollege()
{
	let d1=document.getElementById('collegeDiv')
	d1.style.display="none"
}
</script>
</head>
<body>
<button type="button" onclick="showCollege()">ShowCollegeDetails</button>
<button type="button"onclick="hideCollege()">HideCollegeDetails</button>

<div id="collegeDiv" style="display: none;">
<ul>
<li>BBD</li>
<li>GITM</li>
<li>SRMU</li>
<li>LU</li>
<li>SR</li>
</ul>
</div>
</body>
</html>