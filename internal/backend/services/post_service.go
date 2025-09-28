// internal/services/post_service.go
package services

import (
	"context"
	"forum/internal/backend/models"
	"forum/internal/backend/repository"
	"time"
)

type PostService struct {
	posts repository.PostRepository
}

func NewPostService(pr repository.PostRepository) *PostService { return &PostService{posts: pr} }

func (s *PostService) List(ctx context.Context) ([]models.Post, error) {
	return s.posts.List(ctx)
}

func (s *PostService) Create(ctx context.Context, title, content string) error {
	return s.posts.Create(ctx, title, content, time.Now().Unix())
}
