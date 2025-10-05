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
	const q = `SELECT id, title, content, user_uuid, created_at FROM posts;` // avoid SELECT *
	rows, err := r.DB.QueryContext(ctx, q)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var out []models.Post
	for rows.Next() {
		var p models.Post
		if err := rows.Scan(&p.ID, &p.Title, &p.Content, &p.User_UUID, &p.CreationDate); err != nil {
			return nil, err
		}
		if err := r.FindPostInfo(ctx, &p); err != nil {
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

func (r *PostRepo) FindPostInfo(ctx context.Context, p *models.Post) error {
	query := "select count(*) from comments where post_id==?;"

	rows, err := r.DB.QueryContext(ctx, query, p.ID)
	if err != nil {
		return err
	}
	defer rows.Close()

	for rows.Next() {
		if err := rows.Scan(&p.NumberOfComments); err != nil {
			return err
		}
	}

	query = "select count(*) from reactions where post_id==?;"

	rows, err = r.DB.QueryContext(ctx, query, p.ID)
	if err != nil {
		return err
	}
	defer rows.Close()

	for rows.Next() {
		if err := rows.Scan(&p.NumberOfLikes); err != nil {
			return err
		}
	}

	query = "select distinct categories.name from categories join post_categories on categories.id==post_categories.category_id join posts on post_categories.post_id==posts.id where posts.id==?;"

	rows, err = r.DB.QueryContext(ctx, query, p.ID)
	if err != nil {
		return err
	}
	defer rows.Close()

	var category string
	for rows.Next() {
		if err := rows.Scan(&category); err != nil {
			return err
		}
		p.Categories = append(p.Categories, category)
	}

	query = "select users.username from users where uuid=?"
	rows, err = r.DB.QueryContext(ctx, query, p.User_UUID)
	if err != nil {
		return err
	}
	defer rows.Close()

	for rows.Next() {
		if err := rows.Scan(&p.User_UUID); err != nil {
			return err
		}
	}
	return nil
}
