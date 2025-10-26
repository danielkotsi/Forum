// internal/db/sqlite/user_repo.go
package sqlite

import (
	"context"
	"database/sql"
	"errors"
	"forum/internal/backend/models"
	"os"
)

type UserRepo struct{ DBlogger *DBlogger }

func NewUserRepo(db *sql.DB, logfile *os.File) *UserRepo {
	dblogger := &DBlogger{DB: db, logfile: logfile}
	return &UserRepo{DBlogger: dblogger}
}
func (r *UserRepo) Create(ctx context.Context, u models.User) error {
	const q = `INSERT INTO users(uuid, mail, username, password, type, createdAt) VALUES(?,?,?,?,?,?);`
	_, err := r.DBlogger.LogExecContext(ctx, q, u.UUID, u.Mail, u.Username, u.Password, u.Role, u.CreationDate)
	return err
}

func (r *UserRepo) FindByUsername(ctx context.Context, username string) (models.User, error) {
	const q = `SELECT uuid, mail, username, password, type, createdAt FROM users WHERE username = ?;`
	var u models.User
	err := r.DBlogger.DB.QueryRowContext(ctx, q, username).
		Scan(&u.UUID, &u.Mail, &u.Username, &u.Password, &u.Role, &u.CreationDate)
	if err == sql.ErrNoRows {
		return models.User{}, errors.New("not found")
	}
	return u, err
}

// Provide FindByUUID for session-service
func (r *UserRepo) FindByUUID(ctx context.Context, uuid string) (models.User, error) {
	const q = `SELECT uuid, mail, username, password, type, createdAt FROM users WHERE uuid = ?;`
	var u models.User
	err := r.DBlogger.DB.QueryRowContext(ctx, q, uuid).
		Scan(&u.UUID, &u.Mail, &u.Username, &u.Password, &u.Role, &u.CreationDate)
	if err == sql.ErrNoRows {
		return models.User{}, errors.New("not found")
	}
	return u, err
}

func (r *UserRepo) DeleteByUUID(ctx context.Context, uuid string) error {
	const q = `DELETE FROM users WHERE uuid = ?;`
	_, err := r.DBlogger.LogExecContext(ctx, q, uuid)
	return err
}

func (r *UserRepo) Update(ctx context.Context, u models.User) error {
	const q = `UPDATE users SET mail = ?, username = ?, password = ?, type = ?, createdAt = ? WHERE uuid = ?;`
	_, err := r.DBlogger.LogExecContext(ctx, q, u.Mail, u.Username, u.Password, u.Role, u.CreationDate, u.UUID)
	return err
}

func (r *UserRepo) GetProfile(ctx context.Context, user *models.User) error {
	err := r.FindCreatedPosts(ctx, user)
	if err != nil {
		return err
	}
	err = r.FindLikedPosts(ctx, user)
	if err != nil {
		return err
	}
	err = r.FindUserNotifications(ctx, user)
	if err != nil {
		return err
	}
	err = r.FindUserActivities(ctx, user)
	if err != nil {
		return err
	}
	return nil
}

func (r *UserRepo) FindCreatedPosts(ctx context.Context, user *models.User) error {
	return nil
}

func (r *UserRepo) FindLikedPosts(ctx context.Context, user *models.User) error {
	return nil
}

func (r *UserRepo) FindUserNotifications(ctx context.Context, user *models.User) error {
	return nil
}

func (r *UserRepo) FindUserActivities(ctx context.Context, user *models.User) error {
	return nil
}
