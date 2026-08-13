<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.letustech.lab_management_system.model.Sample" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>View Samples</title>
  <link rel="stylesheet" href="css/sample.css">
</head>
<body>

	<%
  		String alertMsg = (String) request.getAttribute("alertMsg");
  		if (alertMsg != null) {
	%>
  		<script>alert("<%= alertMsg %>");</script>
	<%
  		}
	if (session == null || session.getAttribute("username") == null)
	{
		response.sendRedirect("index.jsp");
	}

	%>

<header>
  <h1>Sample Management</h1>
  <nav>
    <a href="sampleops.jsp">Home</a>
    <a href="addsample.jsp">Add Sample</a>
    <a href="<%= request.getContextPath() %>/UserLogout">Logout</a>
  </nav>
</header>

<main>
    <h2>All Samples</h2>



	<!-- Filter by Status -->


    <form class = "form-filter" method="get" action="ViewSample">
      	<label for="filterStatus">Filter by Status:</label>
      		<select name="status" id="filterStatus">
			        <option value="" <%= (request.getParameter("status") == null || request.getParameter("status").isEmpty()) ? "selected" : "" %>>All</option>
			        <option value="Created" <%= "Created".equals(request.getParameter("status")) ? "selected" : "" %>>Created</option>
			        <option value="In Progress" <%= "In Progress".equals(request.getParameter("status")) ? "selected" : "" %>>In Progress</option>
			        <option value="Completed" <%= "Completed".equals(request.getParameter("status")) ? "selected" : "" %>>Completed</option>
      		</select>

      	<button type="submit">Filter</button>

    </form>




    <!-- Samples Table -->
    <table border="1" id="samplesTable">
      <thead>
        <tr>
          <th>ID</th>
          <th>Description</th>
          <th>Requested By</th>
          <th>Status</th>
          <th>Created Date</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <%
          	// Get the sample list from servlet
	          @SuppressWarnings("unchecked")
	          List<Sample> samples = (List<Sample>) request.getAttribute("samples");

     		// Pagination variables
		        int currentPage = 1;
		        int recordsPerPage = 5;

        		if (request.getParameter("page") != null) {
            		currentPage = Integer.parseInt(request.getParameter("page"));
        		}

        		// If Current Page is 3 and Total Sample 12 then Start = 3-1 * 5 = 10
        		// && end = min(10+5,12) = 12

		        int start = (currentPage - 1) * recordsPerPage;
		        int end = Math.min(start + recordsPerPage, (samples.size()));

	          	if (samples != null && !samples.isEmpty()) {

	          	for(int i = start ;i< end ; i++)
	          	{
	          		Sample s = samples.get(i);
	      %>
	          <tr>
	            <td><%= s.getSampleId() %></td>
	            <td><%= s.getDescription() %></td>
	            <td><%= s.getRequestedBy() %></td>
	            <td><%= s.getStatus() %></td>
	            <td><%= s.getCreatedDate() %></td>
	            <td>

              <form class = "table-form" action="<%= request.getContextPath() %>/updatesamplestatus.jsp?id=<%= s.getSampleId() %>" method="post" >
					<button class = "form-button" type="submit">Edit</button>
			  </form>


              <form class = "table-form" action="<%= request.getContextPath() %>/DeleteSample?id=<%= s.getSampleId() %>" method="post">
                <button class = "form-button" type="submit">Delete</button>
              </form>
            </td>
          </tr>

        <%
              }
         }
        else
         {
        %>
          <tr>
            <td colspan="6" style="text-align:center;">No samples found</td>
          </tr>
        <%
          }
        %>
      </tbody>
    </table>

    <!-- Pagination Controls -->
		<%
		  int totalRecords = (samples.size());
		  int totalPages = (int) Math.ceil(totalRecords * 1.0 / recordsPerPage);

		  if (totalPages > 1) {
		%>
  		<div class="pagination">

    <%-- Previous Button --%>
    <% if (currentPage > 1) { %>
    <%-- We are considering two variable 1. Page and 2. status , because we want to show pagination
    when status is filtered  --%>
      <a href="ViewSample?page=<%= currentPage - 1 %><%= (request.getParameter("status") != null ? "&status=" + request.getParameter("status") : "") %>">
        Previous
      </a>
    <% }

    else { %>
      <span class="disabled">Previous</span>
    <% } %>

    <span> Page <%= currentPage %> of <%= totalPages %></span>

    <%-- Next Button --%>
    <% if (currentPage < totalPages) { %>
      <a href="ViewSample?page=<%= currentPage + 1 %><%= (request.getParameter("status") != null ? "&status=" + request.getParameter("status") : "") %>">
        Next
      </a>
    <% } else { %>
      <span class="disabled">Next</span>
    <% } %>

  </div>
<% } %>

</main>
</body>
</html>