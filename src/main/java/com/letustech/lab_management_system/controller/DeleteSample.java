// While click Delete button on viewsample.jsp call DeleteSample to delete Sample from DB
// Once deleted , Page will get redirected to the ViewSample(Servlet), then ViewServlet 
// is dispatching the existing request to viewsample.jsp

/*
	http://localhost:8080/LabSampleManagement//DeleteSample?id=S-001
	Post Request
	In Param Tab automatically Key Value will be generated
*/

package com.letustech.lab_management_system.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.letustech.lab_management_system.dao.SampleDao;


@WebServlet("/DeleteSample")
public class DeleteSample extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		SampleDao sampledao = new SampleDao();
		String s_id = request.getParameter("id");

		boolean deleted = sampledao.deleteSample(s_id);
		
		if(deleted)
		{
			response.sendRedirect(request.getContextPath()+"/ViewSample");
		}

		
	}

}
