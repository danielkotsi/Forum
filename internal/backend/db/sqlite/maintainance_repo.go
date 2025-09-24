package sqlite

import (
	"database/sql"
	"forum/internal/backend/models"
	"log"
	"time"
)

type Database struct {
	DB     *sql.DB
	Config *models.Config
}

func NewDatabase(conf *models.Config) *sql.DB {
	db := &Database{Config: conf}
	db.Initialize()
	return db.DB
}

func (db *Database) Initialize() {
	//over here i can add the db path from the config
	newdb, err := sql.Open("sqlite3", "../../forum.db")
	if err != nil {
		log.Fatal(err)
	}
	db.DB = newdb
	if err := db.CleanUpDatabase(); err != nil {
		log.Println(err)
	}
}

func (db *Database) CleanUpDatabase() error {

	DbCleanUpRate := time.Duration(time.Hour) * time.Duration(db.Config.Durations.DbCleanUpRate)
	ticker := time.NewTicker(DbCleanUpRate)

	go func() error {
		for range ticker.C {
			query := "DELETE FROM sessions WHERE expiration < ?;"

			_, err := db.DB.Exec(query, time.Now())
			if err != nil {
				log.Println(err)
				return err
			}
		}
		return nil
	}()

	return nil
}
