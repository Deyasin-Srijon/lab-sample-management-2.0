<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 
 <%@ page import="com.letustech.lab_management_system.dao.SampleDao, com.letustech.lab_management_system.model.Sample" %>

<%

	Sample sample = null;

	if (session == null || session.getAttribute("username") == null) 
	{
		response.sendRedirect("index.jsp");
	}

	else
	{
    String s_id = request.getParameter("id");
    
    SampleDao dao = new SampleDao();

    sample = dao.getSampleById(s_id);
	}

%> 
    
    
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Update Sample Status</title>
        <link rel="stylesheet" href="css/sample.css">
    </head>
    <body>
        <header>
            <h1>Sample Management</h1>
            <nav>
                <a href="sampleops.jsp">Home</a>
                <a href="ViewSample">View Sample</a>
                <a href="<%= request.getContextPath() %>/UserLogout">Logout</a>
            </nav>
        </header>



        <form action="<%= request.getContextPath() %>/UpdateSampleStatus" method="post">

                <input type="text" name = "sampleid" value ="<%=sample.getSampleId() %>" readonly style ="cursor:not-allowed">
                <input type="text" value ="<%=sample.getDescription() %>" readonly style ="cursor:not-allowed">
                <input type="text" value ="<%=sample.getRequestedBy() %>" readonly style ="cursor:not-allowed">


                <select id="status" name="status" required>
                  <option value="" disabled selected>Select status</option>
                  <option value="Created">Created</option>
                  <option value="In Progress">In Progress</option>
                  <option value="Completed">Completed</option>
                </select>

                <button type="submit">Update Sample</button>
        </form>

    </body>
</html>