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
	"forum/internal/utils"
)

func New() (http.Handler, *sql.DB) {
	CONFIG := utils.DecodeConf()
	db := sqlite.NewDatabase(&CONFIG)

	idleTTL := time.Duration(time.Minute) * time.Duration(CONFIG.Durations.IdleTTL)
	absoluteTTL := time.Duration(time.Hour) * time.Duration(CONFIG.Durations.AbsoluteTTL)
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
		Config:         &CONFIG,
	}

	// Middleware
	authMW := &middleware.AuthMiddleware{SessionService: sessionService, Config: &CONFIG}

	// Router
	router := &routes.Router{
		PostHandler:    postHandler,
		UserHandler:    userHandler,
		SessionHandler: sessionHandler,
		AuthMiddleware: authMW,
	}

	return router.Setup(), db
}
