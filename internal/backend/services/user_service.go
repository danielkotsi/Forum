package services

import (
	"context"
	"errors"
	"time"

	"forum/internal/backend/models"
	"forum/internal/backend/repository"

	"github.com/gofrs/uuid"
	"golang.org/x/crypto/bcrypt"
)

type UserService struct {
	users repository.UserRepository
}

func NewUserService(ur repository.UserRepository) *UserService { return &UserService{users: ur} }

func (s *UserService) Register(ctx context.Context, mail, username, password, role string) error {
	uid, _ := uuid.NewV4()
	hash, err := bcrypt.GenerateFromPassword([]byte(password), bcrypt.DefaultCost)
	if err != nil {
		return err
	}
	u := models.User{
		UUID:         uid.String(),
		Mail:         mail,
		Username:     username,
		Password:     string(hash),
		Role:         role,
		CreationDate: time.Now(),
	}
	return s.users.Create(ctx, u)
}

func (s *UserService) ValidateCredentials(ctx context.Context, username, password string) (models.User, error) {
	u, err := s.users.FindByUsername(ctx, username)
	if err != nil {
		return models.User{}, err
	}
	if err := bcrypt.CompareHashAndPassword([]byte(u.Password), []byte(password)); err != nil {
		return models.User{}, errors.New("invalid credentials")
	}
	return u, nil
}
