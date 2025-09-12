package main

import (
	"bytes"
	"encoding/json"
	"fmt"
	"forum/internal/models"
	"forum/internal/utils"
	"io"
	"log"
	"net/http"
	"text/template"
)

func getHome(w http.ResponseWriter, r *http.Request) {
	if r.URL.Path != "/" {
		return
	}

	if r.Method != http.MethodGet {
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(400)
		return
	}

	t, err := template.ParseFiles("../../assets/templates/home.page.html")
	if err != nil {
		log.Println(err)
		return
	}

	resp, cookie := utils.MakeRequestwithCookies(r, w, "GET", "http://localhost:8080/", &bytes.Buffer{})
	fmt.Println(cookie)

	defer resp.Body.Close()

	if cookie != nil {
		fmt.Println(cookie.Value)
	}
	//http.SetCookie(w, cookie)

	data, err := io.ReadAll(resp.Body)
	if err != nil {
		log.Println(err)
	}

	var homeresponse models.PostResponse
	if err := json.Unmarshal(data, &homeresponse); err != nil {
		log.Println(err)
	}

	err = t.Execute(w, map[string]models.PostResponse{"Homeresponse": homeresponse})
	if err != nil {
		log.Println(err)
	}
}

func createPost(w http.ResponseWriter, r *http.Request) {

	t, err := template.ParseFiles("../../assets/templates/createpost.page.html")
	if err != nil {
		log.Println(err)
		return
	}

	err = t.Execute(w, nil)
	if err != nil {
		log.Println(err)
	}
}

func getLoginPage(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		log.Println("method not allowed")
		return
	}

	tmp, err := template.ParseFiles("../../assets/templates/login.page.html")
	if err != nil {
		log.Println(err)
		return
	}

	err = tmp.Execute(w, nil)
	if err != nil {
		log.Println(err)
	}
}

func getLogoutPage(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		log.Println("method not allowed")
		return
	}

	tmp, err := template.ParseFiles("../../assets/templates/logout.page.html")
	if err != nil {
		log.Println(err)
		return
	}

	err = tmp.Execute(w, nil)
	if err != nil {
		log.Println(err)
	}
}

func getSignUpPage(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		log.Println("method not allowed")
		return
	}

	tmp, err := template.ParseFiles("../../assets/templates/signup.page.html")
	if err != nil {
		log.Println(err)
		return
	}

	err = tmp.Execute(w, nil)
	if err != nil {
		log.Println(err)
	}
}

func getUserHome(w http.ResponseWriter, r *http.Request) {
}

func getPost(w http.ResponseWriter, r *http.Request) {
	//the id of the post is gonna be parsed in the html as a variable in the href
	//therefore it will be passed in the url automatically
	//i.e. <a href="/userHome/post/{{.post.ID}"</a>
	//	 /userHome/post/3
}
