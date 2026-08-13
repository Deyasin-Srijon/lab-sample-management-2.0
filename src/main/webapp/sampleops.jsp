<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
		<head>
  			<title>Sample Tracker</title>
  			<link rel="stylesheet" href="css/sample.css">
		</head>


	<body>
	
	<%
		String username = "";
			if (session != null && session.getAttribute("username") != null) 
			{
				username = (String) session.getAttribute("username");
			}
		
		else if (session == null || session.getAttribute("username") == null) 
			{
				response.sendRedirect("index.jsp");
			}
	
	%>
	
		<header>
  			<h1 class = "blue">Welcome <%=username %></h1>
		</header>

		

		<div class="center">
		
	  			
	  			<h2>Sample Tracker</h2>
	  			<div class="menu">
			  		<a href="addsample.jsp"><button>Add New Sample</button></a>
			    	<a href="ViewSample"><button>View All Samples</button></a>
			    	<a href="<%= request.getContextPath() %>/UserLogout"><button>Logout</button></a>
	  			</div>
		</div>
	</body>
</html>