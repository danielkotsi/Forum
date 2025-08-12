package main

import (
	"net/http"
)

func (app *app) routes() http.Handler {
	mux := http.NewServeMux()

	mux.HandleFunc("GET /", http.HandlerFunc(app.getHome))
	mux.HandleFunc("POST /store-post", http.HandlerFunc(app.storePost))
	mux.HandleFunc("POST /sign-up", http.HandlerFunc(app.createUser))
	mux.HandleFunc("POST /login", http.HandlerFunc(app.loginUser))
	mux.HandleFunc("POST /logout", http.HandlerFunc(app.logoutUser))
	return mux
}
