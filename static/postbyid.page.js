const likebtns = document.getElementsByName('like-btn');
const dislikebtns = document.getElementsByName('dislike-btn');
const commentdislikebtns = document.getElementsByName('comment-dislike-btn');
const commentlikebtns = document.getElementsByName('comment-like-btn');

function showPopup(id) {
	document.getElementById(id).classList.add('show');
}

function closePopup(id) {
	document.getElementById(id).classList.remove('show');
}

function reactonpostorcomment(btn, url) {

	btn.addEventListener('click', async (e) => {
		e.preventDefault();


		try {
			const response = await fetch(url + btn.id, {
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
}
//add event listeners to react on click
likebtns.forEach((btn) => {
	reactonpostorcomment(btn, '/like-post/');
});

commentlikebtns.forEach((btn) => {
	reactonpostorcomment(btn, '/like-comment/');
});

dislikebtns.forEach((btn) => {
	reactonpostorcomment(btn, '/dislike-post/');
});

commentdislikebtns.forEach((btn) => {
	reactonpostorcomment(btn, '/dislike-comment/');
});
