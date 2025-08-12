package main

import (
	"database/sql"
	"forum/internal/models/sqlite"
	"log"
	"net/http"

	_ "github.com/mattn/go-sqlite3"
)

type app struct {
	services *sqlite.DBservices
}

func main() {

	database, err := sql.Open("sqlite3", "../../forum.db")
	if err != nil {
		log.Println("Error opening the database")
	}

	app := app{
		services: &sqlite.DBservices{
			DB: database,
		},
	}

	server := http.Server{
		Addr:    ":8080",
		Handler: app.AuthMiddleware(app.routes()),
	}

	log.Println("Listening on port :8080")
	server.ListenAndServe()

}
