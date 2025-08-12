package main

import "net/http"

func routes() http.Handler {
	clientmux := http.NewServeMux()

	clientmux.HandleFunc("GET /", getHome)
	clientmux.HandleFunc("GET /login", getLoginPage)
	clientmux.HandleFunc("POST /login", login)
	clientmux.HandleFunc("GET /signup", getSignUpPage)
	clientmux.HandleFunc("POST /signup", signUp)
	clientmux.HandleFunc("GET /userHome", getUserHome)
	clientmux.HandleFunc("GET /create-post", createPost)
	clientmux.HandleFunc("POST /create-post", storePost)
	clientmux.HandleFunc("GET /logout", getLogoutPage)
	clientmux.HandleFunc("POST /logout", logout)
	clientmux.HandleFunc("GET /userHome/post", getPost)
	return clientmux
}
