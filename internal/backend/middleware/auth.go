package middleware

import (
	"context"
	"forum/internal/backend/models"
	"forum/internal/backend/services"
	"log"
	"net/http"
)

type AuthMiddleware struct {
	SessionService *services.SessionService
	Config         *models.Config
}

// Middleware wrapper
func (m *AuthMiddleware) Handler(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		cookie, _ := r.Cookie(m.Config.CookieName)

		var role models.User
		refreshCookie := ""

		if cookie == nil {
			// guest user
			role = models.User{}
		} else {
			// validate/refresh session
			user, newCookie, err := m.SessionService.ValidateAndMaybeRefresh(r.Context(), cookie.Value)
			refreshCookie = newCookie
			if err != nil {
				log.Println(err)
				role = models.User{}
			} else {
				role = user
			}
		}

		// inject user into context
		ctx := context.WithValue(r.Context(), "user", role)

		// refresh cookie if session rotated
		if refreshCookie != "" {
			cookie.Value = refreshCookie
			cookie.MaxAge = 900
			http.SetCookie(w, cookie)
		}

		next.ServeHTTP(w, r.WithContext(ctx))
	})
}
