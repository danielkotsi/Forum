const checkboxes = document.querySelectorAll('input[type="checkbox"]');
const button = document.getElementById('create-post-button');
const div = document.getElementById('create-post');
const likebtns = document.getElementsByName('like-btn');
const dislikebtns = document.getElementsByName('dislike-btn');

function confirmLogout() {
	if (confirm("Are you sure you want to logout?")) {
		document.getElementById('logoutForm').submit();
	}
}




// Load saved state from localStorage
checkboxes.forEach(checkbox => {
	const saved = localStorage.getItem(checkbox.id);
	if (saved !== null) {
		checkbox.checked = JSON.parse(saved);
	}

	// Save state to localStorage on change
	checkbox.addEventListener('change', () => {
		localStorage.setItem(checkbox.id, checkbox.checked);
	});
});





div.style.display = 'none'; // Hides the div
button.addEventListener('click', () => {
	if (div.style.display === 'none') {
		div.style.display = 'block'; // Resets to default
	} else {
		div.style.display = 'none'; // Hides the div
	}
});


//add event listeners to react on click
likebtns.forEach((btn) => {
	console.log(btn.id);

	btn.addEventListener('click', async (e) => {
		e.preventDefault();


		try {
			const response = await fetch('/like-post/' + btn.id, {
				method: 'POST',
			});

			const data = await response.json();

			if (data.success) {
				console.log('success');
				window.location.reload();
			} else {
				console.log('error');
			}
		} catch (error) {
			console.log(error);
		}

	});
});


dislikebtns.forEach((btn) => {
	console.log(btn.id);

	btn.addEventListener('click', async (e) => {
		e.preventDefault();


		try {
			const response = await fetch('/dislike-post/' + btn.id, {
				method: 'POST',
			});

			const data = await response.json();

			if (data.success) {
				console.log('success');
				window.location.reload();
			} else {
				console.log('error');
			}
		} catch (error) {
			console.log(error);
		}

	});

});



// form.addEventListener('submit', async (e) => {
// 	e.preventDefault();
//
// 	// Clear messages
// 	errorList.innerHTML = '';
//
//
// 	try {
// 		const response = await fetch('/signup', {
// 			method: 'POST',
// 			headers: { 'Content-Type': 'application/json' },
// 			body: JSON.stringify(formData)
// 		});
//
// 		const data = await response.json();
//
// 		if (data.success) {
// 			successMessage.textContent = data.message || 'Registration successful!';
// 			showPopup('success-popup');
// 			form.reset();
// 			setTimeout(() => window.location.href = '/login', 2000);
// 		} else {
// 			if (data.errors && data.errors.length > 0) {
// 				data.errors.forEach(error => {
// 					const li = document.createElement('li');
// 					li.textContent = error;
// 					errorList.appendChild(li);
// 				});
// 			} else {
// 				const li = document.createElement('li');
// 				li.textContent = data.message || 'An unknown error occurred.';
// 				errorList.appendChild(li);
// 			}
// 			showPopup('error-popup');
// 		}
// 	} catch (error) {
// 		const li = document.createElement('li');
// 		li.textContent = 'Network error. Please try again.';
// 		errorList.appendChild(li);
// 		showPopup('error-popup');
// 	}
// });

