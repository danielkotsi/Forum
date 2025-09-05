package main

import (
	"encoding/json"
	"fmt"
	"forum/internal/utils"
	"log"
	"net/http"
)

func (app *app) getHome(w http.ResponseWriter, r *http.Request) {
	if r.URL.Path != "/" {
		return
	}

	role := r.Context().Value("role")
	fmt.Println(role)
	if r.Method != http.MethodGet {
		jsondata, err := json.Marshal("Method not allowed")
		if err != nil {
			log.Println(err)
		}
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(400)
		w.Write(jsondata)

		return
	}
	allPosts, err := app.services.GetAll()
	if err != nil {
		http.Error(w, err.Error(), 500)
		return
	}

	jsondata, err := json.Marshal(allPosts)

	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(200)
	w.Write(jsondata)

}

func (app *app) createPost(w http.ResponseWriter, r *http.Request) {

	username := r.FormValue("username")
	content := r.FormValue("content")

	app.services.InsertPost(username, content)

	http.Redirect(w, r, "/", 200)
}

func (app *app) storePost(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		jsondata, err := json.Marshal("Method not allowed")
		if err != nil {
			log.Println(err)
		}
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(400)
		w.Write(jsondata)

		return
	}

	decoder := json.NewDecoder(r.Body)

	var posty struct {
		Username string
		Content  string
	}

	if err := decoder.Decode(&posty); err != nil {
		log.Println(err)
	}

	fmt.Println(posty.Username, posty.Content)
	app.services.InsertPost(posty.Username, posty.Content)

}

func (app *app) createUser(w http.ResponseWriter, r *http.Request) {

	if r.Method != http.MethodPost {
		jsondata, err := json.Marshal("Method not allowed")
		if err != nil {
			log.Println(err)
		}
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(400)
		w.Write(jsondata)

		return
	}

	decoder := json.NewDecoder(r.Body)

	var newUser struct {
		Mail     string `json:"mail"`
		Username string `json:"username"`
		Password string `json:"password"`
	}

	if err := decoder.Decode(&newUser); err != nil {
		log.Println("hello", err)
	}

	utils.StringJsonResponse(w, "User Succesfully Created", 200)

	app.services.CreateUser(newUser.Mail, newUser.Username, newUser.Password)

}

func (app *app) loginUser(w http.ResponseWriter, r *http.Request) {

	if r.Method != http.MethodPost {
		jsondata, err := json.Marshal("Method not allowed")
		if err != nil {
			log.Println(err)
		}
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(400)
		w.Write(jsondata)

		return
	}

	decoder := json.NewDecoder(r.Body)

	var User struct {
		Username string       `json:"username"`
		Password string       `json:"password"`
		Cookie   *http.Cookie `json:"cookie"`
	}

	if err := decoder.Decode(&User); err != nil {
		log.Println(err)
	}

	fmt.Println(User)
	UUID, err, status := app.services.ValidateUser(User.Username, User.Password)
	if err != nil {
		utils.StringJsonResponse(w, err.Error(), status)
		return
	}

	cookievalue, err := app.services.StoreSession(UUID)
	if err != nil {
		log.Println(err)
		utils.StringJsonResponse(w, err.Error(), 500)
	}

	cookie := http.Cookie{
		Name:   "example",
		Value:  cookievalue,
		MaxAge: 2000,
	}

	http.SetCookie(w, &cookie)

	utils.StringJsonResponse(w, "User Logged In", 200)

}

func (app *app) logoutUser(w http.ResponseWriter, r *http.Request) {

	decoder := json.NewDecoder(r.Body)

	var User struct {
		Cookie *http.Cookie `json:"cookie"`
	}

	if err := decoder.Decode(&User.Cookie); err != nil {
		log.Println(err)
	}

	cookievalue := User.Cookie.Value

	if err := app.services.DeleteSession(cookievalue); err != nil {
		log.Println(err)
	}

	User.Cookie.MaxAge = -1

	http.SetCookie(w, User.Cookie)

}
