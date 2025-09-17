// internal/app/app.go
package app

import (
	"database/sql"
	"net/http"
	"time"

	"forum/internal/backend/db/sqlite"
	"forum/internal/backend/handlers"
	"forum/internal/backend/middleware"
	"forum/internal/backend/routes"
	"forum/internal/backend/services"
)

const (
	idleTTL     = 30 * time.Minute
	absoluteTTL = 24 * time.Hour
)

func New(db *sql.DB) http.Handler {
	// Repos
	postRepo := sqlite.NewPostRepo(db)
	userRepo := sqlite.NewUserRepo(db)
	sessionRepo := sqlite.NewSessionRepo(db)

	// Services
	postService := services.NewPostService(postRepo)
	userService := services.NewUserService(userRepo)
	sessionService := services.NewSessionService(sessionRepo, userRepo, idleTTL, absoluteTTL)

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
