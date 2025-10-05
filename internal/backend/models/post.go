package models

import "time"

type Post struct {
	ID               int
	Title            string
	Content          string
	User_UUID        string
	CreationDate     time.Time
	Categories       []string
	NumberOfComments int
	NumberOfLikes    int
	// BestComment      Comment
	//The Best Comment atribute can be implemented in order to show in the home page under the post the best comment for each post
}

type Comment struct {
	ID           int
	Content      string
	User_UUID    string
	Post_id      string
	CreationDate time.Time
}
