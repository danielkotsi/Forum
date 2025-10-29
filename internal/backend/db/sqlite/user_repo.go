// internal/db/sqlite/user_repo.go
package sqlite

import (
	"context"
	"database/sql"
	"errors"
	"fmt"
	"forum/internal/backend/models"
	"os"
)

type UserRepo struct{ DBlogger *DBlogger }

func NewUserRepo(db *sql.DB, logfile *os.File) *UserRepo {
	dblogger := &DBlogger{DB: db, logfile: logfile}
	return &UserRepo{DBlogger: dblogger}
}
func (r *UserRepo) Create(ctx context.Context, u models.User) error {
	const q = `INSERT INTO users(uuid, mail, username, password, type, createdAt, verified) VALUES(?,?,?,?,?,?,?);`
	_, err := r.DBlogger.LogExecContext(ctx, q, u.UUID, u.Mail, u.Username, u.Password, u.Role, u.CreationDate, u.Verified)
	return err
}

func (r *UserRepo) FindByUsername(ctx context.Context, username string) (models.User, error) {
	const q = `SELECT uuid, mail, username, password, type, createdAt, verified FROM users WHERE username = ?;`
	var u models.User
	err := r.DBlogger.DB.QueryRowContext(ctx, q, username).
		Scan(&u.UUID, &u.Mail, &u.Username, &u.Password, &u.Role, &u.CreationDate, &u.Verified)
	if err == sql.ErrNoRows {
		return models.User{}, errors.New("not found")
	}
	return u, err
}

// Provide FindByUUID for session-service
func (r *UserRepo) FindByUUID(ctx context.Context, uuid string) (models.User, error) {
	const q = `SELECT uuid, mail, username, password, type, createdAt, verified FROM users WHERE uuid = ?;`
	var u models.User
	err := r.DBlogger.DB.QueryRowContext(ctx, q, uuid).
		Scan(&u.UUID, &u.Mail, &u.Username, &u.Password, &u.Role, &u.CreationDate, &u.Verified)
	if err == sql.ErrNoRows {
		return models.User{}, errors.New("not found")
	}
	return u, err
}

func (r *UserRepo) FindByEmail(ctx context.Context, email string) (models.User, error) {
	const q = `SELECT uuid, mail, username, password, type, createdAt, verified FROM users WHERE mail = ?;`
	var u models.User
	err := r.DBlogger.DB.QueryRowContext(ctx, q, email).
		Scan(&u.UUID, &u.Mail, &u.Username, &u.Password, &u.Role, &u.CreationDate, &u.Verified)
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
	const q = `UPDATE users SET mail = ?, username = ?, password = ?, type = ?, createdAt = ?, verified = ? WHERE uuid = ?;`
	_, err := r.DBlogger.LogExecContext(ctx, q, u.Mail, u.Username, u.Password, u.Role, u.CreationDate, u.Verified, u.UUID)
	return err
}

func (s *UserRepo) VerifyEmail(ctx context.Context, uuid string) error {
	user, err := s.FindByUUID(ctx, uuid)
	if err != nil {
		return fmt.Errorf("user not found: %w", err)
	}

	if user.Verified {
		return fmt.Errorf("user already verified")
	}

	user.Verified = true
	return s.Update(ctx, user)
}

func (r *UserRepo) UpdateVerification(ctx context.Context, uuid string, verified bool) error {
	_, err := r.DBlogger.DB.ExecContext(ctx, `
        UPDATE users SET verified = ? WHERE uuid = ?
    `, verified, uuid)
	return err
}
