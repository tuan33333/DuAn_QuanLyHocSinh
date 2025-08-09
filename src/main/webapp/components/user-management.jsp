<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<div class="bg-gray-100">

	<jsp:include page="/components/user-table.jsp"></jsp:include>
	<jsp:include page="/components/user-form.jsp"></jsp:include>
	
</div>

<script>
function setUserData(button) {
    const userId = button.getAttribute('data-user-id');
    const userName = button.getAttribute('data-user-name');
    const userEmail = button.getAttribute('data-user-email');
    const userRole = button.getAttribute('data-user-role');

	document.getElementById('user_id').value = userId;
    document.getElementById('user_name').value = userName;
    document.getElementById('user_email').value = userEmail;
    document.getElementById('user_email').disabled = true;
    document.getElementById('user_password').value="**********";
    document.getElementById('user_password').disabled = true;
    document.getElementById('user_role').value = userRole.trim().toLowerCase();

    document.getElementById('user_name').focus(); 
}

function newUser() {
	document.getElementById('user_id').value = "";
    document.getElementById('user_name').value = '';
    document.getElementById('user_email').value = '';
    document.getElementById('user_email').disabled = false;
    document.getElementById('user_password').value = ''
    document.getElementById('user_password').disabled = false;
    document.getElementById('user_role').value = 'student';
    
    document.getElementById('user_name').focus();
}


function deleteUser(userId) {
	const modal = document.getElementById("modal-id");
	modal.classList.remove("hidden");
	
	const cancel = document.getElementById("cancel-delete-btn");
	const confirm = document.getElementById("confirm-delete-btn");
	
	cancel.onclick = (e) => {
		modal.classList.add("hidden");
	}
	
	confirm.onclick = (e) => {
		fetch("/StudentManagement/admin/users?id="+userId, {
		    method: 'DELETE',
		    headers: {
		        'Content-Type': 'text/plain',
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
