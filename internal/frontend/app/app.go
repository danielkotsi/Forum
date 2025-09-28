package app

import (
	"forum/internal/backend/models"
	"forum/internal/frontend/handlers"
	"forum/internal/frontend/middleware"
	"forum/internal/frontend/repositories"
	"forum/internal/frontend/routes"
	"forum/internal/utils"
	"html/template"
	"net/http"
)

func New() (http.Handler, *models.Config) {
	CONFIG := utils.DecodeConf()
	tmpl := template.Must(template.ParseGlob("../../assets/templates/*.page.html"))

	frontendservice := front_end_repo.NewFrontEndRepo(tmpl, &CONFIG)
	posthandlers := &handlers.PostHandlers{FrontEndService: frontendservice}
	gethandlers := &handlers.GetHandlers{FrontEndService: frontendservice}
	rlMW := middleware.InitializeIPRateLimiter(&CONFIG)
	router := &routes.Router{
		PostHandlers:           posthandlers,
		GetHandlers:            gethandlers,
		RateLimitingMiddleware: rlMW,
	}
	return router.Setup(), &CONFIG
}
