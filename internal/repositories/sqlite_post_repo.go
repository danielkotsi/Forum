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

func (r *SQLitePostRepo) CreatePost(post *models.Post, categoryIDs []int) (int, error) {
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

func (r *SQLitePostRepo) GetByPostID(id int) (*models.Post, error) {
	post := &models.Post{}
	var createdAt string

	err := r.db.QueryRow(`
SELECT p.id, p.title, p.content, p.author_id, p.created_at,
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
		log.Printf("Warning: Failed to parse timestamp: %v", err)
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

func (r *SQLitePostRepo) GetAllPosts() ([]*models.Post, error) {
	rows, err := r.db.Query(`
	SELECT p.id, p.title, p.content, p.author_id, p.created_at,
	COALESCE(SUM(v.value), 0) as votes
	FROM posts p
	LEFT JOIN votes v ON v.post_id = p.id
	GROUP BY p.id
	ORDER BY p.created_at DESC
	`)

	if err != nil {
		return nil, fmt.Errorf("Failed to query posts: %v", err)
	}
	defer rows.Close()

	var posts []*models.Post
	for rows.Next() {
		post := &models.Post{}
		var createdAt string
		if err := rows.Scan(
			&post.ID, &post.Title, &post.Content, &post.AuthorID, &post.CreatedAt, &post.Votes,
		); err != nil {
			return nil, fmt.Errorf("Failed to scan post: %v", err)
		}
		post.CreatedAt, _ = time.Parse("2006-01-02 15:04:05", createdAt)
		posts = append(posts, post)
	}
	return posts, nil
}

func (r *SQLitePostRepo) GetPostsByCategory(categoryID int) ([]*models.Post, error) {
	var exists bool
	err := r.db.QueryRow(`SELECT 1 FROM categories WHERE category_id = ?`, categoryID).Scan(&exists)
	if err != nil {
		if errors.Is(err, sql.ErrNoRows) {
			return nil, fmt.Errorf("Category not found")
		}
		return nil, fmt.Errorf("Category does not exist: %v", err)
	}

	rows, err := r.db.Query(`
	SELECT p.id, p.title, p.content, p.author_id, p.created_at,
	COALESCE(SUM(v.value), 0) as votes
	FROM posts p
	JOIN post_categories pc ON p.id = pc.post_idnil
	WHERE pc.category_id = ?
	GROUP BY p.id
	ORDER BY p.created_at DESC
	`, categoryID)
	if err != nil {
		return nil, fmt.Errorf("Failed to query post by category: %v", err)
	}
	defer rows.Close()

	var posts []*models.Post
	for rows.Next() {
		post := &models.Post{}
		var createdAt string
		if err := rows.Scan(
			&post.ID, &post.Title, &post.Content, &post.AuthorID, &post.CreatedAt, &post.Votes,
		); err != nil {
			return nil, fmt.Errorf("Failed to scan post: %v", err)
		}
		post.CreatedAt, _ = time.Parse("2006-01-02 15:04:05", createdAt)
		posts = append(posts, post)
	}
	return posts, nil
}

func (r *SQLitePostRepo) GetPostsByAthor(authorID int) ([]*models.Post, error) {
	var exists bool
	err := r.db.QueryRow(`SELECT 1 FROM users WHERE id = ?`, authorID).Scan(&exists)
	if err != nil {
		if errors.Is(err, sql.ErrNoRows) {
			return nil, fmt.Errorf("Author not found")
		}
		return nil, fmt.Errorf("Author does not exist: %v", err)
	}
	rows, err := r.db.Query(`
	SELECT p.id, p.title, p.content, p.author_id, p.created_at,
	COALESCE(SUM(v.value), 0) as votes
	FROM posts p
	LEFT JOIN votes v ON v.post_id = p.id
	WHERE us.id = ?
	GROUP BY p.id
	ORDER BY p.created_at DESC
	`, authorID)
	if err != nil {
		return nil, fmt.Errorf("Failed to query post by author: %v", err)
	}
	defer rows.Close()

	var posts []*models.Post
	for rows.Next() {
		post := &models.Post{}
		var createdAt string
		if err := rows.Scan(
			&post.ID, &post.Title, &post.Content, &post.AuthorID, &post.CreatedAt, &post.Votes,
		); err != nil {
			return nil, fmt.Errorf("Failed to scan post: %v", err)
		}
		post.CreatedAt, _ = time.Parse("2006-01-02 15:04:05", createdAt)
		posts = append(posts, post)
	}
	return posts, nil
}

// AddPostCategory associates categories with a post (complete version)
func (r *SQLitePostRepo) AddPostCategory(postID int, categoryIDs []int) error {
	if len(categoryIDs) == 0 {
		return nil // Nothing to do
	}

	tx, err := r.db.Begin()
	if err != nil {
		return fmt.Errorf("Transaction begin failed: %v", err)
	}
	defer tx.Rollback()

	// Verify post exists
	postExists, err := r.postExists(tx, postID)
	if err != nil {
		return err
	}
	if !postExists {
		return fmt.Errorf("Post ID %d does not exist", postID)
	}

	// Prepare batch insert
	stmt, err := tx.Prepare("INSERT OR IGNORE INTO post_categories (post_id, category_id) VALUES (?, ?)")
	if err != nil {
		return fmt.Errorf("Statement preparation failed: %v", err)
	}
	defer stmt.Close()

	// Process each category
	for _, catID := range categoryIDs {
		// Verify category exists
		catExists, err := r.categoryExists(tx, catID)
		if err != nil {
			return fmt.Errorf("Category verification failed: %v", err)
		}
		if !catExists {
			return fmt.Errorf("Category ID %d does not exist", catID)
		}

		// Create association
		if _, err := stmt.Exec(postID, catID); err != nil {
			return fmt.Errorf("Association failed for category %d: %v", catID, err)
		}
	}

	return tx.Commit()
}

// postExists checks if a post exists (used internally by AddPostCategory)
func (r *SQLitePostRepo) postExists(tx *sql.Tx, postID int) (bool, error) {
	var exists bool
	err := tx.QueryRow("SELECT 1 FROM posts WHERE id = ?", postID).Scan(&exists)
	if err != nil {
		if err == sql.ErrNoRows {
			return false, nil
		}
		return false, fmt.Errorf("Failed to check post existence: %v", err)
	}
	return true, nil
}

// categoryExists checks if a category exists (used internally by AddPostCategory)
func (r *SQLitePostRepo) categoryExists(tx *sql.Tx, categoryID int) (bool, error) {
	var exists bool
	err := tx.QueryRow("SELECT 1 FROM categories WHERE id = ?", categoryID).Scan(&exists)
	if err != nil {
		if err == sql.ErrNoRows {
			return false, nil
		}
		return false, fmt.Errorf("Failed to check category existence: %v", err)
	}
	return true, nil
}

func (r *SQLitePostRepo) DeletePost(postId int) error {

	_, err := r.db.Exec(`DELETE FROM posts WHERE posts_id = ?`, postId)
	if err != nil {
		return fmt.Errorf("Failed to delete post: %v", err)
	}
	return nil

}
