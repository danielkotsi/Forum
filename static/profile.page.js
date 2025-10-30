const notificationsbutton = document.getElementById('notification-button');

const notificationcontainer = document.getElementById('notifications');

notificationsbutton.addEventListener("click", () => {
	if (notificationcontainer.style.display === 'flex') {
		notificationcontainer.style.display = 'none'
	} else {
		notificationcontainer.style.display = 'flex'
	}
});
