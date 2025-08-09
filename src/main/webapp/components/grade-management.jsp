<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<div class="bg-gray-100">

	<jsp:include page="/components/grade-table.jsp"></jsp:include>
	<jsp:include page="/components/grade-form.jsp"></jsp:include>
	
</div>

<script>
function setGradeData(button) {
    const gradeId = button.getAttribute('data-grade-id');
    const gradeStudent = button.getAttribute('data-grade-student');
    const gradeCourse = button.getAttribute('data-grade-course');
    const gradeValue = button.getAttribute('data-grade-value');

    document.getElementById('grade_id').value = gradeId;
    document.getElementById('student_name').value = gradeStudent;
    document.getElementById('course_name').value = gradeCourse;
    document.getElementById('grade_value').value = gradeValue;

    document.getElementById('student_name').focus(); 
}

function deleteGrade(id) {
		const modal = document.getElementById("modal-id");
		modal.classList.remove("hidden");
		
		const cancel = document.getElementById("cancel-delete-btn");
		const confirm = document.getElementById("confirm-delete-btn");
		
		cancel.onclick = (e) => {
			modal.classList.add("hidden");
		}
		
		confirm.onclick = (e) => {
			fetch("/StudentManagement/admin/grades?id="+id, {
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
