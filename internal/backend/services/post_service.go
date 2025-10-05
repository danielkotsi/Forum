// internal/services/post_service.go
package services

import (
	"context"
	"forum/internal/backend/models"
	"forum/internal/backend/repository"
	"forum/internal/utils"
	"net/http"
	"time"
)

type PostService struct {
	posts repository.PostRepository
}

func NewPostService(pr repository.PostRepository) *PostService { return &PostService{posts: pr} }

func (s *PostService) List(ctx context.Context, r *http.Request) ([]models.Post, error) {
	postCategories := utils.FindParamsFromURL(r, "category")
	return s.posts.ListByCategory(ctx, postCategories)
}

func (s *PostService) Create(ctx context.Context, title, content string) error {
	return s.posts.Create(ctx, title, content, time.Now().Unix())
}
