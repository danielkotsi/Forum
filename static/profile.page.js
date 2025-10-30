const notificationsbutton = document.getElementById('notification-button');

const notificationcontainer = document.getElementById('notifications');
const unseennotifications = document.getElementsByName('notification');

notificationsbutton.addEventListener("click", () => {
	if (notificationcontainer.style.display === 'flex') {
		notificationcontainer.style.display = 'none'
	} else {
		notificationcontainer.style.display = 'flex'
	}
});

unseennotifications.forEach((not) => {
	const href = not.href
	not.addEventListener('click', async (e) => {
		e.preventDefault();


		try {
			const response = await fetch('/see-notification/' + not.id, {
				method: 'POST',
			});

			const data = await response.json();

			if (data.success) {
				console.log(data);
				window.location.href = href
			} else {
				console.log('error');
			}
		} catch (error) {
			console.log(error);
		}
	});
});
