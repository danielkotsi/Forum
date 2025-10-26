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
function showPopup(id) {
	document.getElementById(id).classList.add('show');
}

function closePopup(id) {
	document.getElementById(id).classList.remove('show');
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





if (div) {
	div.style.display = 'none'; // Hides the div
	button.addEventListener('click', () => {
		if (div.style.display === 'none') {
			div.style.display = 'block'; // Resets to default
		} else {
			div.style.display = 'none'; // Hides the div
		}
	});
}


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
				showPopup('error-popup');
				console.log('error');
			}
		} catch (error) {
			showPopup('error-popup');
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
				showPopup('error-popup');
				console.log('error');
			}
		} catch (error) {
			showPopup('error-popup');
			console.log(error);
		}

	});

});



