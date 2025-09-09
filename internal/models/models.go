package models

import "time"

type Post struct {
	ID           int
	Title        string
	Content      string
	CreationDate time.Time
}

type Users struct {
	UUID         string
	Mail         string
	Username     string
	Password     string
	Role         string
	CreationDate time.Time
}

type Sessions struct {
	UUID         string
	CookieValue  string
	CreationDate time.Time
	Expiration   time.Time
}
