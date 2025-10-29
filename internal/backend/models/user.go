package models

import "time"

type User struct {
	UUID         string
	Mail         string
	Username     string
	Password     string
	Role         string
	CreationDate time.Time
	Verified     bool
}
