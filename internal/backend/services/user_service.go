package services

import (
	"context"
	"errors"
	"forum/internal/backend/models"
	"forum/internal/backend/repository"
	"net/http"
	"strings"
	"time"

	"github.com/gofrs/uuid"
	"golang.org/x/crypto/bcrypt"
)

type UserService struct {
	users repository.UserRepository
}

func NewUserService(ur repository.UserRepository, post repository.PostRepository) *UserService {
	return &UserService{users: ur}
}

func (s *UserService) GetProfile(ctx context.Context, r *http.Request) (resp models.User, err error) {

	user := ctx.Value("user").(models.User)
	if user.UUID == "" {
		return resp, errors.New("User Action from Guest")
	}
	err = s.users.GetProfile(ctx, &user)
	if err != nil {
		return resp, err
	}
	return user, nil
}

func (s *UserService) CountUnseenNotifications(profresp *models.ProfileResponse) {

	counter := 0

	for _, notification := range profresp.Notifications {
		if !notification.Seen {
			counter++
		}
	}

	profresp.UnseenNotifications = counter
}

func (s *UserService) SeeNotification(ctx context.Context, r *http.Request) error {
	user := ctx.Value("user").(models.User)
	if user.UUID == "" {
		return errors.New("User Action from Guest")
	}

	userId := user.UUID
	notId := strings.TrimPrefix(r.URL.Path, "/see-notification/")
	if err := s.users.SeeNotification(ctx, notId, userId); err != nil {
		return err
	}
	return nil
}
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
