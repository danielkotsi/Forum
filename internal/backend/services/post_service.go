// internal/services/post_service.go
package services

import (
	"context"
	"encoding/json"
	"fmt"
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

func (s *PostService) Create(ctx context.Context, r *http.Request, user models.User) error {
	decoder := json.NewDecoder(r.Body)
	var PostInfo struct {
		Title      string
		Content    string
		Categories []string
	}
	if err := decoder.Decode(&PostInfo); err != nil {
		return err
	}

	fmt.Println(PostInfo.Categories)
	return s.posts.Create(ctx, PostInfo.Title, PostInfo.Content, user.UUID, time.Now().Unix())
}
