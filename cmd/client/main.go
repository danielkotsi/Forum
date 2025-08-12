package main

import (
	"log"
	"net/http"
)

func main() {
	srv := http.Server{
		Addr: ":3000",

		Handler: routes(),
	}

	log.Println("Listening on post :3000")
	srv.ListenAndServe()
}
