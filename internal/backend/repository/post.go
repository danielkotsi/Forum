// internal/repository/post.go
package repository

import (
	"context"
	"forum/internal/backend/models"
)

type PostRepository interface {
	List(ctx context.Context) ([]models.Post, error)
	Create(ctx context.Context, title, content string, createdAt int64) error
}
