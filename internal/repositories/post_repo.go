package repositories

import (
	"forum/internal/models"
)

type PostRepository interface {
	CreatePost(post *models.Post, categoryID []int) error
	GetByPostID(id int) (*models.Post, error)
	GetAllPosts() (*[]models.Post, error)
	GetPostsByCategory(categoryID int) ([]*models.Post, error)
	GetPostsByAthor(authorID int) ([]*models.Post, error)
	AddPostCategories(postID int, categoryIDs []int) error
	DeletePost(postId int) error
}
