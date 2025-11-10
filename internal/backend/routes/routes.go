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
	mux.HandleFunc("POST /edit-post/", r.PostHandler.EditPost)
	mux.HandleFunc("POST /create-comment/", r.PostHandler.CreateComment)
	mux.HandleFunc("POST /edit-comment/", r.PostHandler.EditComment)
	mux.HandleFunc("POST /like-post/", r.PostHandler.LikePost)
	mux.HandleFunc("POST /like-comment/", r.PostHandler.LikeComment)
	mux.HandleFunc("POST /dislike-post/", r.PostHandler.DislikePost)
	mux.HandleFunc("POST /dislike-comment/", r.PostHandler.DislikeComment)
	mux.HandleFunc("POST /remove-post/", r.PostHandler.RemovePost)
	mux.HandleFunc("POST /remove-comment/", r.PostHandler.RemoveComment)

	// Users
	mux.HandleFunc("POST /sign-up", r.UserHandler.CreateUser)
	mux.HandleFunc("GET /profile", r.UserHandler.GetProfile)
	mux.HandleFunc("POST /see-notification/", r.UserHandler.SeeNotification)

	// Sessions
	mux.HandleFunc("POST /login", r.SessionHandler.LoginUser)
	mux.HandleFunc("POST /logout", r.SessionHandler.LogoutUser)

	// Wrap with middleware
	return r.AuthMiddleware.Handler(mux)
}
