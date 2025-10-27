// internal/db/sqlite/user_repo.go
package sqlite

import (
	"context"
	"database/sql"
	"errors"
	"fmt"
	"forum/internal/backend/models"
	"os"
	"time"
)

type UserRepo struct {
	DBlogger *DBlogger
	PostRepo *PostRepo
}

func NewUserRepo(db *sql.DB, logfile *os.File, post *PostRepo) *UserRepo {
	dblogger := &DBlogger{DB: db, logfile: logfile}
	return &UserRepo{DBlogger: dblogger, PostRepo: post}
}
func (r *UserRepo) Create(ctx context.Context, u models.User) error {
	const q = `INSERT INTO users(uuid, mail, username, password, type, createdAt) VALUES(?,?,?,?,?,?);`
	_, err := r.DBlogger.LogExecContext(ctx, q, u.UUID, u.Mail, u.Username, u.Password, u.Role, u.CreationDate)
	return err
}

func (r *UserRepo) FindByUsername(ctx context.Context, username string) (models.User, error) {
	const q = `SELECT uuid, mail, username, password, type, createdAt FROM users WHERE username = ?;`
	var u models.User
	err := r.DBlogger.DB.QueryRowContext(ctx, q, username).
		Scan(&u.UUID, &u.Mail, &u.Username, &u.Password, &u.Role, &u.CreationDate)
	if err == sql.ErrNoRows {
		return models.User{}, errors.New("not found")
	}
	return u, err
}

// Provide FindByUUID for session-service
func (r *UserRepo) FindByUUID(ctx context.Context, uuid string) (models.User, error) {
	const q = `SELECT uuid, mail, username, password, type, createdAt FROM users WHERE uuid = ?;`
	var u models.User
	err := r.DBlogger.DB.QueryRowContext(ctx, q, uuid).
		Scan(&u.UUID, &u.Mail, &u.Username, &u.Password, &u.Role, &u.CreationDate)
	if err == sql.ErrNoRows {
		return models.User{}, errors.New("not found")
	}
	return u, err
}

func (r *UserRepo) DeleteByUUID(ctx context.Context, uuid string) error {
	const q = `DELETE FROM users WHERE uuid = ?;`
	_, err := r.DBlogger.LogExecContext(ctx, q, uuid)
	return err
}

func (r *UserRepo) Update(ctx context.Context, u models.User) error {
	const q = `UPDATE users SET mail = ?, username = ?, password = ?, type = ?, createdAt = ? WHERE uuid = ?;`
	_, err := r.DBlogger.LogExecContext(ctx, q, u.Mail, u.Username, u.Password, u.Role, u.CreationDate, u.UUID)
	return err
}

func (r *UserRepo) GetProfile(ctx context.Context, user *models.User) error {
	err := r.FindCreatedPosts(ctx, user)
	if err != nil {
		return err
	}
	err = r.FindLikedPosts(ctx, user)
	if err != nil {
		return err
	}
	err = r.FindUserNotifications(ctx, user)
	if err != nil {
		return err
	}
	err = r.FindUserActivities(ctx, user)
	if err != nil {
		return err
	}
	return nil
}

func (r *UserRepo) FindCreatedPosts(ctx context.Context, user *models.User) error {
	query := "SELECT * from posts where user_uuid==?"

	rows, err := r.DBlogger.DB.QueryContext(ctx, query, user.UUID)
	if err != nil {
		return err
	}

	for rows.Next() {
		var p models.Post
		var postime time.Time
		if err := rows.Scan(&p.ID, &p.Title, &p.Content, &p.User_UUID, &p.ImagePath, &postime); err != nil {
			return err
		}
		p.CreationDate = postime.Format("2006-01-02 15:04:05")
		err = r.PostRepo.FindPostInfo(ctx, &p)
		if err != nil {
			return err
		}
		user.CreatedPosts = append(user.CreatedPosts, p)
	}
	fmt.Println("hello these are the created posts", user.CreatedPosts)
	return nil
}

func (r *UserRepo) FindLikedPosts(ctx context.Context, user *models.User) error {
	query := "select distinct posts.id,posts.title,posts.content,posts.user_uuid,posts.image,posts.created_at from posts join reactions on posts.id==reactions.post_id  where reactions.user_uuid==? and like==true;"

	rows, err := r.DBlogger.DB.QueryContext(ctx, query, user.UUID)
	if err != nil {
		return err
	}

	for rows.Next() {
		var p models.Post
		var postime time.Time
		if err := rows.Scan(&p.ID, &p.Title, &p.Content, &p.User_UUID, &p.ImagePath, &postime); err != nil {
			return err
		}
		p.CreationDate = postime.Format("2006-01-02 15:04:05")
		err = r.PostRepo.FindPostInfo(ctx, &p)
		if err != nil {
			return err
		}
		user.LikedPosts = append(user.LikedPosts, p)
	}
	fmt.Println("hello these are the liked posts", user.LikedPosts)
	return nil
}

func (r *UserRepo) FindUserNotifications(ctx context.Context, user *models.User) error {
	return nil
}

func (r *UserRepo) FindUserActivities(ctx context.Context, user *models.User) error {
	return nil
}
