// internal/repository/post.go
package repository

import (
	"context"
	"forum/internal/backend/models"
)

type PostRepository interface {
	ListByCategory(ctx context.Context, postCategories []string) ([]models.Post, error)
	Create(ctx context.Context, title, user_uui, content string, createdAt int64) error
}
