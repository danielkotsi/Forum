package models

import "time"

type User struct {
	UUID          string
	Mail          string
	Username      string
	Password      string
	Role          string
	CreationDate  time.Time
	Notifications []Notification
	Activitues    []Notification
	LikedPosts    []Post
	CreatedPosts  []Post
}

type Notification struct {
	User   string
	Action string
	Post   Post
	Seen   bool
}

type Activity struct {
}
