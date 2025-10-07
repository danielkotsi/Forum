// internal/repository/post.go
package repository

import (
	"context"
	"forum/internal/backend/models"
)

type PostRepository interface {
	ListByCategory(ctx context.Context, postCategories []string) ([]models.Post, error)
	FindPostbyID(ctx context.Context, post_id string) (models.Post, error)
	Create(ctx context.Context, postinfo *models.PostInfo, user_uuid string, createdAt int64) error
}
