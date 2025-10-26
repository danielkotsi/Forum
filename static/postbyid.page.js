const likebtns = document.getElementsByName('like-btn');
const dislikebtns = document.getElementsByName('dislike-btn');

function showPopup(id) {
	document.getElementById(id).classList.add('show');
}

function closePopup(id) {
	document.getElementById(id).classList.remove('show');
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

