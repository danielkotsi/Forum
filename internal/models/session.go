package models

import "time"

type Session struct {
	UUID         string
	CookieValue  string
	CreationDate time.Time
	Expiration   time.Time
}
