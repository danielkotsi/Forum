package main

import (
	"context"
	"log"
	"net/http"
)

func (app *app) AuthMiddleware(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {

		cookie, _ := r.Cookie("example")

		var role string
		switch cookie {
		case nil:
			role = "guest"
		default:
			//ValidateCookiealsoreturns the user struct, in case we want to incorporate the role
			//as if admin or user and do something with it
			//we can pass it to all the requests using the context
			_, err := app.services.ValidateCookie(cookie)
			if err != nil {
				log.Println(err)
				role = "guest"
			} else {
				role = "user"
			}
		}
		ctx := context.WithValue(r.Context(), "role", role)

		next.ServeHTTP(w, r.WithContext(ctx))
	})
}
