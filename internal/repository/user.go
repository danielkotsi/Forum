// internal/repository/user.go
package repository

import (
	"context"
	"forum/internal/models"
)

type UserRepository interface {
	FindByUsername(ctx context.Context, username string) (models.User, error)
	Create(ctx context.Context, u models.User) error
}
