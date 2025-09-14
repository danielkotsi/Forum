package main

import (
	"context"
	"forum/internal/models"
	"log"
	"net/http"
)

func (app *app) AuthMiddleware(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {

		cookie, _ := r.Cookie("example")

		var role models.Users
		refreshCookie := ""
		switch cookie {
		case nil:
			role = models.Users{}
		default:
			//ValidateCookiealsoreturns the user struct, in case we want to incorporate the role
			//as if admin or user and do something with it
			//we can pass it to all the requests using the context
			user, err, refreshCook := app.services.ValidateCookie(cookie)
			refreshCookie = refreshCook
			if err != nil {
				log.Println(err)
				role = models.Users{}
			} else {
				role = user
			}
		}
		ctx := context.WithValue(r.Context(), "user", role)

		if refreshCookie != "" {
			cookie.Value = refreshCookie
			cookie.MaxAge = 900
			http.SetCookie(w, cookie)
		}
		next.ServeHTTP(w, r.WithContext(ctx))
	})
}
