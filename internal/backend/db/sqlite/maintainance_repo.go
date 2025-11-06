package sqlite

import (
	"database/sql"
	"fmt"
	"forum/internal/backend/models"
	"log"
	"os"
	"os/exec"
	"time"
)

type Database struct {
	DB      *sql.DB
	Config  *models.Config
	logfile *os.File
}

func NewDatabase(conf *models.Config, logfile *os.File) *sql.DB {
	db := &Database{Config: conf, logfile: logfile}
	db.Initialize()
	return db.DB
}

func (db *Database) Initialize() {
	//over here i can add the db path from the config
	newdb, err := sql.Open("sqlite3", "../../forum.db")
	if err != nil {
		log.Fatal(err)
	}
	newdb.Exec("PRAGMA foreign_keys=ON;")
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
			db.Maintain()
		}
		return nil
	}()

	return nil
}

func (db *Database) Maintain() error {
	query := "DELETE FROM sessions WHERE expiration < ?;"

	fmt.Println("hello")
	_, err := db.DB.Exec(query, time.Now())
	if err != nil {
		log.Println(err)
		return err
	}
	db.CopyToBackUp()
	if err := db.logfile.Truncate(0); err != nil {
		log.Println(err)
	}
	return nil
}
func (db *Database) CopyToBackUp() {
	command := exec.Command("cp", "../../forum.db", "../../back-up/backup.db")
	err := command.Run()
	if err != nil {
		log.Println(err)
	}
}
