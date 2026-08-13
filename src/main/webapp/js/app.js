function handleAddSample(event) {
  event.preventDefault(); // stop normal form submission

  const sample_id = document.getElementById("sampleid").value.trim();
  const description = document.getElementById("description").value.trim();
  const requestedBy = document.getElementById("requestedBy").value.trim();
  const status = document.getElementById("status").value.trim();

  // Prepare form data
  const formData = new URLSearchParams();
		  formData.append("sampleid", sample_id);
		  formData.append("description", description);
		  formData.append("requestedBy", requestedBy);
		  formData.append("status", status);

  // Send to servlet
  fetch("AddSample", {
		    method: "POST",
		    headers: { "Content-Type": "application/x-www-form-urlencoded" },
		    body: formData.toString()
  })
  
  .then(response => {
		    if (response.status === 201) {
		      alert("Sample added successfully!");  
		    } 
			else if (response.status === 400) {
		      alert("Failed to add sample: Duplicate Sample ID or invalid data.");
		    } 
			else {
		      alert("Unexpected error: " + response.status);
		    }
			event.target.reset();	// So that all Sample Login page reset after clicking Add Sample button
  })
  
  .catch(error => {
		    console.error("Error:", error);
		    alert("Could not connect to server.");
  });
}