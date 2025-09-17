package frontend

import "net/http"

func (a *App) Routes() http.Handler {
	mux := http.NewServeMux()

	mux.HandleFunc("GET /", a.GetHome)
	mux.HandleFunc("GET /login", a.GetLoginPage)
	mux.HandleFunc("POST /login", a.PostLogin)
	mux.HandleFunc("GET /signup", a.GetSignUpPage)
	mux.HandleFunc("POST /signup", a.PostSignUp)
	mux.HandleFunc("GET /userHome", a.GetUserHome)
	mux.HandleFunc("GET /create-post", a.GetCreatePost)
	mux.HandleFunc("POST /create-post", a.PostStorePost)
	mux.HandleFunc("POST /logout", a.PostLogout)

	return mux
}
