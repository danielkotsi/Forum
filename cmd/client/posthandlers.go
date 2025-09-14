package main

import (
	"bytes"
	"encoding/json"
	"fmt"
	"forum/internal/utils"
	"log"
	"net/http"
)

func storePost(w http.ResponseWriter, r *http.Request) {

	username := "Daniel"
	content := r.FormValue("content")

	var post struct {
		Username string `json:"username"`
		Content  string `json:"content"`
	}

	post.Username = username
	post.Content = content

	data, err := json.Marshal(post)
	if err != nil {
		log.Println(err)
	}

	body := bytes.NewBuffer(data)
	fmt.Println(body)

	resp, err := http.Post("http://localhost:8080/store-post", "application/json; charset=utf-8", body)
	if err != nil {
		log.Println(err)
	}
	defer resp.Body.Close()

	http.Redirect(w, r, "/", http.StatusFound)
}

func login(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		//need to return http.Status with error
		log.Println("method not allowed")
		return
	}

	var User struct {
		Username string `json:"username"`
		Password string `json:"password"`
		Role     string `json:"role"`
	}
	User.Username = r.FormValue("username")
	User.Password = r.FormValue("password")
	User.Role = "user"

	data, err := json.Marshal(User)
	if err != nil {
		log.Println(err)
	}
	fmt.Println(string(data))
	body := bytes.NewBuffer(data)

	resp, _ := utils.MakeRequestwithCookies(r, w, "POST", "http://localhost:8080/login", body)
	defer resp.Body.Close()

	// http.SetCookie(w, cookie)

	http.Redirect(w, r, "/", http.StatusFound)
}

func signUp(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		log.Println("method not allowed")
		return
	}

	var newUser struct {
		Mail     string `json:"mail"`
		Username string `json:"username"`
		Password string `json:"password"`
		Role     string `json:"role"`
	}
	mail := r.FormValue("mail")
	username := r.FormValue("username")
	password := r.FormValue("password")
	newUser.Mail = mail
	newUser.Username = username
	newUser.Password = password
	newUser.Role = "user"

	data, err := json.Marshal(newUser)
	if err != nil {
		log.Println(err)
	}

	body := bytes.NewBuffer(data)

	fmt.Println(body)
	resp, err := http.Post("http://localhost:8080/sign-up", "application/json; charset=utf-8", body)
	if err != nil {
		log.Println(err)
	}
	defer resp.Body.Close()

	http.Redirect(w, r, "/", http.StatusFound)
}

func logout(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		//need to return http.Status with error
		log.Println("method not allowed")
		return
	}
	// utils.MakeRequestwithCookies(r, w, "POST", "http://localhost:8080/logout", &bytes.Buffer{})
	cookie, err := r.Cookie("example")
	if err != nil {
		log.Println(err)
	}

	if cookie != nil {

		data, err := json.Marshal(cookie)
		if err != nil {
			log.Println(err)
		}
		fmt.Println(string(data))

		body := bytes.NewBuffer(data)

		resp, err := http.Post("http://localhost:8080/logout", "application/json; charset=utf-8", body)
		if err != nil {
			log.Println(err)
		}
		defer resp.Body.Close()

		allcookies := resp.Cookies()
		for _, c := range allcookies {
			if c.Name == "example" {
				cookie = c
			}
		}

		http.SetCookie(w, cookie)
	} else {
		http.SetCookie(w, nil)
	}

	http.Redirect(w, r, "/", http.StatusFound)
}
