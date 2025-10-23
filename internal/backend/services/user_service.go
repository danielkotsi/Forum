package services

import (
	"context"
	"errors"
	"fmt"
	"time"

	"forum/internal/backend/models"
	"forum/internal/backend/repository"
	"forum/internal/utils"

	"github.com/gofrs/uuid"
	"golang.org/x/crypto/bcrypt"
)

type UserService struct {
	users repository.UserRepository
}

func NewUserService(ur repository.UserRepository) *UserService {
	return &UserService{users: ur}
}

// ValidationError wraps multiple validation errors
type ValidationError struct {
	Errors []string
}

func (e ValidationError) Error() string {
	if len(e.Errors) == 0 {
		return "validation error"
	}
	return e.Errors[0] // Return first error for error interface
}

func (s *UserService) Register(ctx context.Context, mail, username, password, repeat_password, role string) error {
	clean, validationErrors := utils.SanitizeAndValidateNewUser(mail, username, password, repeat_password, role)
	if len(validationErrors) > 0 {
		return ValidationError{Errors: validationErrors}
	}

	// Έλεγχοι ύπαρξης
	existingUser, _ := s.users.FindByUsername(ctx, clean.Username)
	if existingUser.Username != "" {
		return ValidationError{Errors: []string{"Username already exists"}}
	}
	existingMail, _ := s.users.FindByEmail(ctx, clean.Mail)
	if existingMail.Mail != "" {
		return ValidationError{Errors: []string{"Email already exists"}}
	}

	uid, _ := uuid.NewV4()
	hash, err := bcrypt.GenerateFromPassword([]byte(clean.Password), bcrypt.DefaultCost)
	if err != nil {
		return err
	}

	u := models.User{
		UUID:         uid.String(),
		Mail:         clean.Mail,
		Username:     clean.Username,
		Password:     string(hash),
		Role:         clean.Role,
		CreationDate: time.Now(),
		Verified:     false,
	}

	// Αποθήκευση χρήστη
	if err := s.users.Create(ctx, u); err != nil {
		return err
	}

	// Στείλε email επιβεβαίωσης (ασύγχρονα)
	go func() {
		link := fmt.Sprintf("http://localhost:8080/verify?uuid=%s", uid.String())
		if err := utils.SendVerificationEmail(u.Mail, link); err != nil {
			fmt.Println("Error sending verification email:", err)
		}
	}()

	return nil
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

func (s *UserService) VerifyEmail(ctx context.Context, uuid string) error {
	// 1. Βρες τον χρήστη
	user, err := s.users.FindByUUID(ctx, uuid)
	if err != nil {
		return fmt.Errorf("user not found: %w", err)
	}

	// 2. Έλεγξε αν είναι ήδη verified
	if user.Verified {
		return fmt.Errorf("email already verified")
	}

	// 3. Ενημέρωσε τη βάση ότι είναι verified
	err = s.users.UpdateVerification(ctx, uuid, true)
	if err != nil {
		return fmt.Errorf("failed to update verification: %w", err)
	}

	return nil
}
