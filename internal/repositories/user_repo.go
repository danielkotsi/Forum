package repositories

import "forum/internal/models"

type UserRepository interface {
	Create(user *models.User) (int, error)
	GetByID(id int) (*models.User, error)
	GetByEmail(email string) (*models.User, error)
	GetByUsername(username string) (*models.User, error)
	Update(user *models.User) error
	Delete(id int) error
	UpdateLastLogin(id int) error
}
