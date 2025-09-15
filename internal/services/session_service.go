// internal/services/session_service.go
package services

import (
	"context"
	"time"

	"forum/internal/models"
	"forum/internal/repository"

	"github.com/gofrs/uuid"
)

type SessionService struct {
	sessions repository.SessionRepository
	users    repository.UserRepository
	IdleTTL  time.Duration // e.g., 15 * time.Minute
}

func NewSessionService(sr repository.SessionRepository, ur repository.UserRepository, idleTTL time.Duration) *SessionService {
	return &SessionService{sessions: sr, users: ur, IdleTTL: idleTTL}
}

func (s *SessionService) CreateOrGet(ctx context.Context, userUUID string) (string, error) {
	if sess, err := s.sessions.FindByUUID(ctx, userUUID); err == nil && sess.UUID != "" {
		// Return existing cookie value if still valid
		if time.Now().Before(sess.Expiration) {
			return sess.CookieValue, nil
		}
		// Expired: delete & recreate
		_ = s.sessions.DeleteByCookie(ctx, sess.CookieValue)
	}
	id, _ := uuid.NewV4()
	cv := id.String()
	ns := models.Session{
		UUID:         userUUID,
		CookieValue:  cv,
		CreationDate: time.Now(),
		Expiration:   time.Now().Add(s.IdleTTL),
	}
	if err := s.sessions.Create(ctx, ns); err != nil {
		return "", err
	}
	return cv, nil
}

func (s *SessionService) ValidateAndMaybeRefresh(ctx context.Context, cookie string) (models.User, string, error) {
	sess, err := s.sessions.FindByCookie(ctx, cookie)
	if err != nil {
		return models.User{}, "", err
	}

	// Sliding window: if expiring within window, rotate cookie + extend TTL
	if time.Now().Add(s.IdleTTL / 2).After(sess.Expiration) {
		_ = s.sessions.DeleteByCookie(ctx, cookie)
		id, _ := uuid.NewV4()
		newCookie := id.String()
		sess.CookieValue = newCookie
		sess.CreationDate = time.Now()
		sess.Expiration = time.Now().Add(s.IdleTTL)
		if err := s.sessions.Create(ctx, sess); err != nil {
			return models.User{}, "", err
		}
		u, err := s.users.FindByUsername(ctx, "") // replace with FindByUUID if you have it
		return u, newCookie, err
	}

	// Still valid, return current user
	// Prefer a FindByUUID on user repo
	u, err := s.users.FindByUsername(ctx, sess.UUID)
	return u, "", err
}

func (s *SessionService) DeleteByCookie(ctx context.Context, cookie string) error {
	return s.sessions.DeleteByCookie(ctx, cookie)
}
