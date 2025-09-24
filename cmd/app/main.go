package main

import (
	"database/sql"
	"log"
	"net/http"

	"forum/internal/backend/app"

	_ "github.com/mattn/go-sqlite3"
)

func main() {
	db, err := sql.Open("sqlite3", "../../forum.db")
	if err != nil {
		log.Fatal(err)
	}
	defer db.Close()

	handler := app.New(db)

	server := &http.Server{
		Addr:    ":8080",
		Handler: handler,
	}

	log.Println("Listening on :8080")
	log.Fatal(server.ListenAndServe())
}
