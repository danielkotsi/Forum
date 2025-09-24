package app

import (
	"forum/internal/backend/models"
	"forum/internal/frontend2/repositories"
	"forum/internal/utils"
	"html/template"
	"net/http"
)

// needs to return the handler, which contains all the routes and the middleware. and the config to add the timeouts for the server
func New() (http.Handler, *models.Config) {
	CONFIG := utils.DecodeConf()
	tmpl := template.Must(template.ParseGlob("../../assets/templates/*.page.html"))

	frontendservice := front_end_repo.NewFrontEndRepo(tmpl, &CONFIG)
	posthandlers := &handlers.PostHandler{FrontEndService: frontendservice}
	gethandlers := &handlers.GetHandler{FrontEndService: frontendservice}
	rlMW := &middleware.RateLimitingMiddlware{FrontEndService: frontendservice}
	router := &routes.Router{
		PostHandler:            posthandlers,
		GetHandler:             gethandlers,
		RateLimitingMiddleware: rlMW,
	}
	return router.Setup(), &CONFIG
}
