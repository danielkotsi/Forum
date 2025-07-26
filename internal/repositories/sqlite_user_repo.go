package repositories

import (
	"database/sql"
	"fmt"
	"forum/internal/models"
	"time"
)

type SQLiteUserRepo struct {
	db *sql.DB
}

func NewSQLiteUserRepo(db *sql.DB) *SQLiteUserRepo {
	return &SQLiteUserRepo{db: db}
}

func (r *SQLiteUserRepo) CreateUser(user *models.User) (int, error) {
	res, err := r.db.Exec(`
		INSERT INTO users (username, email, password_hash)
		VALUES (?, ?, ?, ?, ?)
	`, user.Username, user.Email, user.PasswordHash)

	if err != nil {
		return 0, fmt.Errorf("user creation failed: %v", err)
	}

	id, err := res.LastInsertId()
	return int(id), err
}

func (r *SQLiteUserRepo) GetByUserID(id int) (*models.User, error) {
	user := &models.User{}
	var (
		createdAt   string
		lastLoginAt sql.NullString
	)

	err := r.db.QueryRow(`
		SELECT id, username, email, password_hash, created_at, 
		       last_login_at, is_active, role
		FROM users
		WHERE id = ?
	`, id).Scan(
		&user.ID, &user.Username, &user.Email, &user.PasswordHash,
		&createdAt, &lastLoginAt, &user.IsActive, &user.Role,
	)

	if err != nil {
		if err == sql.ErrNoRows {
			return nil, fmt.Errorf("user not found")
		}
		return nil, fmt.Errorf("failed to get user: %v", err)
	}

	// Parse timestamps
	user.CreatedAt, _ = time.Parse("2006-01-02 15:04:05", createdAt)
	if lastLoginAt.Valid {
		user.LastLoginAt, _ = time.Parse("2006-01-02 15:04:05", lastLoginAt.String)
	}

	return user, nil
}

// Implement other methods following the same pattern...
