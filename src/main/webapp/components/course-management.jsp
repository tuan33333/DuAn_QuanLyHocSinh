<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<div class="bg-gray-100">

	<jsp:include page="/components/course-table.jsp"></jsp:include>
	<jsp:include page="/components/course-form.jsp"></jsp:include>
	
</div>

<script type="text/javascript">
function setCourseData(button) {
    const courseId = button.getAttribute('data-course-id');
    const courseName = button.getAttribute('data-course-name');
    const lecturerId = button.getAttribute('data-lecturer-id');

    document.getElementById('course-id-input').value = courseId;
    document.getElementById('course-name-input').value = courseName;
    document.getElementById('lecturer-id-input').value = lecturerId;

    document.getElementById('course-name-input').focus(); 
}

function newCourse() {
	  document.getElementById('course-id-input').value = "";
	    document.getElementById('course-name-input').value = "";
	    document.getElementById('lecturer-id-input').value = "${user.name}-ID:${user.userId}";
	    document.getElementById('course-name-input').focus();
}

function deleteCourse(courseId) {
	const modal = document.getElementById("modal-id");
	modal.classList.remove("hidden");
	
	const cancel = document.getElementById("cancel-delete-btn");
	const confirm = document.getElementById("confirm-delete-btn");
	
	cancel.onclick = (e) => {
		modal.classList.add("hidden");
	}
	
	confirm.onclick = (e) => {
		fetch("/StudentManagement/admin/courses?id="+courseId, {
		    method: 'DELETE',
		    headers: {
		        'Content-Type': 'text/plain',  // Set content type to plain text
		    },
		})
		.then(response => {
		    if (!response.ok) {
		        throw new Error('Failed to delete the resource');
		    } else {
		    	location.reload();
		    }
		})
		.catch(error => {
		    console.error('Error:', error);
		});
		
	}
	
	
	
}


</script>
