// internal/app/app.go
package app

import (
	"database/sql"
	"net/http"
	"time"

	"forum/internal/db/sqlite"
	"forum/internal/handlers"
	"forum/internal/middleware"
	"forum/internal/routes"
	"forum/internal/services"
)

func New(db *sql.DB) http.Handler {
	// Repos
	postRepo := sqlite.NewPostRepo(db)
	userRepo := sqlite.NewUserRepo(db)
	sessionRepo := sqlite.NewSessionRepo(db)

	// Services
	postService := services.NewPostService(postRepo)
	userService := services.NewUserService(userRepo)
	sessionService := services.NewSessionService(sessionRepo, userRepo, 15*time.Minute)

	// Handlers
	postHandler := &handlers.PostHandler{PostService: postService}
	userHandler := &handlers.UserHandler{UserService: userService}
	sessionHandler := &handlers.SessionHandler{
		SessionService: sessionService,
		UserService:    userService,
	}

	// Middleware
	authMW := &middleware.AuthMiddleware{SessionService: sessionService}

	// Router
	router := &routes.Router{
		PostHandler:    postHandler,
		UserHandler:    userHandler,
		SessionHandler: sessionHandler,
		AuthMiddleware: authMW,
	}

	return router.Setup()
}
