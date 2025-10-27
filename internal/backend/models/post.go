package models

import "time"

type Post struct {
	ID               string
	Title            string
	Content          string
	User_UUID        string
	CreationDate     string
	Categories       []string
	Liked            bool
	Disliked         bool
	NumberOfComments int
	NumberOfLikes    int
	NumberOfDislikes int
	Comments         []Comment
	ImagePath        string
	// BestComment      Comment
	//The Best Comment atribute can be implemented in order to show in the home page under the post the best comment for each post
}

type Comment struct {
	ID               int
	Content          string
	User_UUID        string
	Post_id          string
	CreationDate     time.Time
	NumberOfLikes    int
	NumberOfDislikes int
	Liked            bool
	Disliked         bool
}

type PostInfo struct {
	Title      string
	Content    string
	Categories []string
	ImagePath  string
}
