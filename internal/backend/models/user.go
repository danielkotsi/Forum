package models

import "time"

type User struct {
<<<<<<< HEAD
	UUID          string
	Mail          string
	Username      string
	Password      string
	Role          string
	CreationDate  time.Time
	Notifications []Notification
	Activities    []Activity
	LikedPosts    []Post
	CreatedPosts  []Post
}

type Notification struct {
	ID       int
	Username string
	Action   string
	Post     Post
	Comment  Comment
	Seen     bool
}

type Activity struct {
	Action       string
	Post         Post
	Comment      Comment
	CreationDate string
=======
	UUID         string
	Mail         string
	Username     string
	Password     string
	Role         string
	CreationDate time.Time
	Verified     bool
>>>>>>> origin/feature/Authendication
}
