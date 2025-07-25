package repositories

import (
	"database/sql"
	"errors"
	"fmt"
	"forum/internal/models"
	"log"
	"time"
)

type SQLitePostRepo struct {
	db *sql.DB
}

func NewSQLitePostRepo(db *sql.DB) *SQLitePostRepo {
	return &SQLitePostRepo{db: db}
}

func (r *SQLitePostRepo) Create(post *models.Post, categoryIDs []int) (int, error) {
	tx, err := r.db.Begin()
	if err != nil {
		return 0, fmt.Errorf("Failed to begin transaction: %v", err)
	}
	defer tx.Rollback()

	res, err := tx.Exec(
		`INSERT INTO posts (title, content, author_id) VALUES (?, ?, ?)`,
		post.Title, post.Content, post.AuthorID,
	)
	if err != nil {
		return 0, fmt.Errorf("Failed to insert post: %v", err)
	}

	postID, err := res.LastInsertId()
	if err != nil {
		return 0, fmt.Errorf("Failed to get last insert ID: %v", err)
	}

	if len(categoryIDs) > 0 {
		stmt, err := tx.Prepare(`INSERT INTO post_categories (post_id, category_id) VALUES (?, ?)`)
		if err != nil {
			return 0, fmt.Errorf("Failed to prepare category statement: %v", err)
		}
		defer stmt.Close()

		for _, catID := range categoryIDs {
			if _, err := stmt.Exec(postID, catID); err != nil {
				return 0, fmt.Errorf("Failed to insert post category: %v", err)
			}
		}
	}
	if err := tx.Commit(); err != nil {
		return 0, fmt.Errorf("failed to commit transaction: %v", err)
	}
	return int(postID), nil
}

func (r *SQLitePostRepo) GetByID(id int) (*models.Post, error) {
	post := &models.Post{}
	var createdAt string

	err := r.db.QueryRow(`
SELECT p.id, p.title, p,content, p.author_id, p.created_at,
COALESCE(SUM(v.value), 0) as votes
FROM posts p
LEFT JOIN votes v ON v.post_id = p.id
WHERE p.id = ?
GROUP BY p.id
`, id).Scan(&post.ID, &post.Title, &post.Content, &post.AuthorID, &post.CreatedAt, &post.Votes)
	if err != nil {
		if errors.Is(err, sql.ErrNoRows) {
			return nil, fmt.Errorf("Post not found")
		}
		return nil, fmt.Errorf("Failed to get post: %v", err)
	}

	post.CreatedAt, err = time.Parse("2006-01-02 15:04:05", createdAt)
	if err != nil {
		log.Printf("Warning: failed to parse timestamp: %v", err)
	}

	rows, err := r.db.Query(`
		SELECT c.name 
		FROM post_categories pc
		JOIN categories c ON pc.category_id = c.id
		WHERE pc.post_id = ?
	`, id)
	if err != nil {
		return nil, fmt.Errorf("Failed to get categories: %v", err)
	}
	defer rows.Close()

	for rows.Next() {
		var category string
		if err := rows.Scan(&category); err != nil {
			return nil, fmt.Errorf("Failed to scan category: %v", err)
		}
		post.Categories = append(post.Categories, category)
	}

	return post, nil

}
