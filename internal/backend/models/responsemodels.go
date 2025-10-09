package models

type PostResponse struct {
	Username string   `json:"username"`
	Category []string `json:"category"`
	Posts    []Post   `json:"posts"`
}
