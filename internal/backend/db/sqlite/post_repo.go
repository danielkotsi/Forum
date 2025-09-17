// internal/db/sqlite/post_repo.go
package sqlite

import (
	"context"
	"database/sql"

	"forum/internal/backend/models"
)

type PostRepo struct{ DB *sql.DB }

func NewPostRepo(db *sql.DB) *PostRepo { return &PostRepo{DB: db} }

func (r *PostRepo) List(ctx context.Context) ([]models.Post, error) {
	const q = `SELECT id, title, content, createdAt FROM posts;` // avoid SELECT *
	rows, err := r.DB.QueryContext(ctx, q)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var out []models.Post
	for rows.Next() {
		var p models.Post
		if err := rows.Scan(&p.ID, &p.Title, &p.Content, &p.CreationDate); err != nil {
			return nil, err
		}
		out = append(out, p)
	}
	return out, rows.Err()
}

func (r *PostRepo) Create(ctx context.Context, title, content string, createdAt int64) error {
	const q = `INSERT INTO posts(title, content, createdAt) VALUES(?, ?, datetime(?, 'unixepoch'));`
	_, err := r.DB.ExecContext(ctx, q, title, content, createdAt)
	return err
}
