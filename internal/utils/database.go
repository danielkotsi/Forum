package utils

import (
	"database\sql"
	"fmt"
	"log"
	"github.com/mattn/go-sqlite3"

)

func InitDB(filepath string) (*sql.DB, error) {
	db, err := sql.Open("sqlite3", filepath)
	if err != nil {
		return nil, fmt.ErrorF("Failed to open database: %v", err)
	}

	if err := db.Ping(); err != nil {
		return nil, fmt.ErrorF("Failed to ping database: %v", err)
	}

	log.Println("Successfully connected to database.")
	return db, nil
}