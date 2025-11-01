package routes

import (
	"forum/internal/frontend/handlers"
	"forum/internal/frontend/middleware"
	"net/http"
)

type Router struct {
	PostHandlers           *handlers.PostHandlers
	GetHandlers            *handlers.GetHandlers
	RateLimitingMiddleware *middleware.IPRateLimiter
}

func (router *Router) Setup() http.Handler {
	mux := http.NewServeMux()

	mux.HandleFunc("GET /", router.GetHandlers.GetLanding)
	mux.HandleFunc("GET /posts", router.GetHandlers.GetHome)
	mux.HandleFunc("GET /postbyid/", router.GetHandlers.GetPostbyID)
	mux.HandleFunc("GET /login", router.GetHandlers.GetLoginPage)
	mux.HandleFunc("POST /login", router.PostHandlers.PostLogin)
	mux.HandleFunc("POST /resend-verification", router.PostHandlers.PostResendVerification)
	mux.HandleFunc("POST /create-comment/", router.PostHandlers.PostCreateComment)
	mux.HandleFunc("GET /signup", router.GetHandlers.GetSignUpPage)
	mux.HandleFunc("POST /signup", router.PostHandlers.PostSignUp)
	mux.HandleFunc("GET /auth/signup", router.GetHandlers.GetSocialSignup)
	mux.HandleFunc("GET /auth/callback", router.GetHandlers.GetSocialSignupCallback)
	mux.HandleFunc("GET /verify", router.GetHandlers.VerifyEmail)
	mux.HandleFunc("POST /like-post/", router.PostHandlers.PostLikePost)
	mux.HandleFunc("POST /dislike-post/", router.PostHandlers.PostDislikePost)
	// mux.HandleFunc("GET /userHome", router.GetHandlers.GetUserHome)
	mux.HandleFunc("GET /create-post", router.GetHandlers.GetCreatePost)
	mux.HandleFunc("POST /create-post", router.PostHandlers.PostStorePost)
	mux.HandleFunc("POST /logout", router.PostHandlers.PostLogout)
	mux.Handle("GET /static/", http.StripPrefix("/static/", http.FileServer(http.Dir("../../static/"))))
	return router.RateLimitingMiddleware.Handler(mux)
}
