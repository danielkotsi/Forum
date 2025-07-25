package repositories

import (
	"forum/internal/models"
)

type PostRepository interface {
	Create(post *models.Post, categoryID []int) error
	GetByID(id int) (*models.Post, error)
	GetAll() (*[]models.Post, error)
	GetByCategory(categoryID int) ([]*models.Post, error)
	GetByAthor(authorID int) ([]*models.Post, error)
	AddCategories(postID int, categoryIDs []int) error
	Delete(id int) error
}
