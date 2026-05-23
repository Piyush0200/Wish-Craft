<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<h1>Hello JSP</h1>

	<!--scriptlets -->

	<%
	String name = "Riya";
	int age = 21;
	%>
	<!--<%-- <%= %> --%> expression-> to print variable's value -->
	<h1 style="color: teal">
		Hello<%=name%></h1>
	<p style="color: pink; font-size: 20px">
		You are
		<%=age%>
		years old
	</p>

	<%
	String[] userNames = { "Eva", "Gaurav", "Estuti" };
	String[] courseName = { "Java", "Spring", "Android" };
	%>

	<table style="border:solid">
		<thead>
			<tr>
				<th>Name</th>
				<th>Course</th>
			</tr>

		</thead>
		<tbody>
<%for(int i=0;i<userNames.length;i++)
{ 
%>

<tr><td><%=userNames[i] %></td>
<td><%=courseName[i] %></td></tr>

<%} %>


</tbody>
	</table>













</body>
</html>