package routes

import (
	"net/http"

	"forum/internal/backend/handlers"
	"forum/internal/backend/middleware"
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
	mux.HandleFunc("GET /", r.PostHandler.GetHome)
	mux.HandleFunc("GET /postbyid/", r.PostHandler.GetPostByID)
	mux.HandleFunc("POST /store-post", r.PostHandler.StorePost)
	mux.HandleFunc("POST /create-comment/", r.PostHandler.CreateComment)
	mux.HandleFunc("POST /like-post/", r.PostHandler.LikePost)
	mux.HandleFunc("POST /dislike-post/", r.PostHandler.DislikePost)

	// Users
	mux.HandleFunc("POST /signup", r.UserHandler.CreateUser)
	mux.HandleFunc("GET /verify", r.UserHandler.VerifyEmail)

	// Sessions
	mux.HandleFunc("POST /login", r.SessionHandler.LoginUser)
	mux.HandleFunc("POST /logout", r.SessionHandler.LogoutUser)
	mux.HandleFunc("POST /resend-verification", r.SessionHandler.ResendVerificationEmail)

	// Wrap with middleware
	return r.AuthMiddleware.Handler(mux)
}
