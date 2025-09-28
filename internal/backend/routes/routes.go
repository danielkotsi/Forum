package routes

import (
	"net/http"

	"forum/internal/backend/handlers"
	"forum/internal/backend/middleware"
	"forum/internal/backend/models"
)

type Router struct {
	PostHandler    *handlers.PostHandler
	UserHandler    *handlers.UserHandler
	SessionHandler *handlers.SessionHandler
	AuthMiddleware *middleware.AuthMiddleware
}

func (r *Router) Setup() http.Handler {
	mux := http.NewServeMux()

	// Posts
	mux.HandleFunc("GET /", func(w http.ResponseWriter, req *http.Request) {
		user := req.Context().Value("user") // assert to models.User in handler
		//why do we do this assertion? Doesn't this assertion happen after the middleware if we do it like this?
		r.PostHandler.GetHome(w, req, user.(models.User))
	})
	mux.HandleFunc("POST /store-post", r.PostHandler.StorePost)

	// Users
	mux.HandleFunc("POST /sign-up", r.UserHandler.CreateUser)

	// Sessions
	mux.HandleFunc("POST /login", r.SessionHandler.LoginUser)
	mux.HandleFunc("POST /logout", r.SessionHandler.LogoutUser)

	// Wrap with middleware
	return r.AuthMiddleware.Handler(mux)
}
