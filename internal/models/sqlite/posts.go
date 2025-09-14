package sqlite

import (
	"database/sql"
	"errors"
	"forum/internal/models"
	"github.com/gofrs/uuid"
	"golang.org/x/crypto/bcrypt"
	"log"
	"net/http"
	"time"
)

type DBservices struct {
	DB *sql.DB
}

func (m *DBservices) GetAll() (allPosts []models.Post, err error) {

	query := "SELECT * FROM posts;"

	rows, err := m.DB.Query(query)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	for rows.Next() {
		var post models.Post
		if err := rows.Scan(&post.ID, &post.Title, &post.Content, &post.CreationDate); err != nil {
			return nil, err
		}
		allPosts = append(allPosts, post)
	}

	err = rows.Err()
	if err != nil {
		return nil, err
	}

	return allPosts, nil
}

func (m *DBservices) InsertPost(username string, content string) {

	query := "INSERT INTO posts(title,content,createdAt) VALUES(?,?,?);"

	_, err := m.DB.Exec(query, username, content, time.Now())
	if err != nil {
		log.Println(err)
		return
	}
}

func (m *DBservices) CreateUser(mail string, username string, password string, role string) {

	UniqueId, err := uuid.NewGen().NewV4()
	if err != nil {
		log.Println(err)
		return
	}

	hashedPassword, err := bcrypt.GenerateFromPassword([]byte(password), 10)
	if err != nil {
		log.Println(err)
		return
	}

	query := "INSERT INTO users(uuid,mail,username,password,type,createdAt) VALUES(?,?,?,?,?,?);"

	_, err = m.DB.Exec(query, UniqueId, mail, username, hashedPassword, role, time.Now())
	if err != nil {
		log.Println(err)
		return
	}

}

func (m *DBservices) ValidateUser(username string, password string) (UUID string, err error, status int) {

	query := "SELECT * FROM users WHERE username = ?;"

	rows, err := m.DB.Query(query, username)
	if err != nil {
		log.Println(err)
		return "", err, 500
	}
	defer rows.Close()

	var user models.Users
	counter := 0

	for rows.Next() {
		if counter > 0 {
			err = errors.New("Multiple occurences of this username")
			log.Println(err)
			return "", err, 400
		}
		counter++
		if err := rows.Scan(&user.UUID, &user.Mail, &user.Username, &user.Password, &user.Role, &user.CreationDate); err != nil {
			log.Println(err)
			return "", err, 500
		}
	}

	if user.Username == "" {

		err = errors.New("no user found with that username")
		log.Println(err)
		return "", err, 400
	}

	if err := bcrypt.CompareHashAndPassword([]byte(user.Password), []byte(password)); err != nil {
		err = errors.New("Wrong Password Given")
		log.Println(err)
		return "", err, 400
	}
	log.Println("VALID USER")
	return user.UUID, nil, 200

}

func (m *DBservices) StoreSession(UUID string) (cookievalue string, err error) {

	query := "SELECT * FROM sessions WHERE UUID = ?;"

	rows, err := m.DB.Query(query, UUID)
	if err != nil {
		log.Println(err)
		return "", err
	}
	defer rows.Close()

	var session models.Sessions
	counter := 0

	for rows.Next() {
		if counter > 0 {
			err = errors.New("Multiple occurences of this cookie")
			log.Println(err)
			return "", err
		}
		counter++
		if err := rows.Scan(&session.UUID, &session.CookieValue, &session.CreationDate, &session.Expiration); err != nil {
			log.Println(err)
			return "", err
		}
	}

	if session.UUID != "" {
		return session.CookieValue, nil
	}

	UniqueId, err := uuid.NewGen().NewV4()
	if err != nil {
		log.Println(err)
		return "", err
	}

	cookievalue = UniqueId.String()

	duration := 16 * time.Minute
	query = "INSERT INTO sessions (uuid,cookie,createdAt,expiration) VALUES(?,?,?,?);"
	_, err = m.DB.Exec(query, UUID, cookievalue, time.Now(), time.Now().Add(duration))
	if err != nil {
		return "", err
	}

	return cookievalue, nil
}

func (m *DBservices) DeleteSession(UUID string) (err error) {

	query := "DELETE FROM sessions WHERE cookie=?;"

	_, err = m.DB.Exec(query, UUID)
	if err != nil {
		return err
	}

	return nil
}

func (m *DBservices) ValidateSession(UUID string) (sessionexists bool, err error) {

	query := "SELECT * FROM sessions WHERE UUID = ?;"
	rows, err := m.DB.Query(query, UUID)
	if err != nil {
		return sessionexists, err
	}
	defer rows.Close()

	counter := 0

	for rows.Next() {
		counter++
		if counter > 0 {
			err = errors.New("Session already exists for this user")
			log.Println(err)
			return true, err
		}
	}
	return false, nil
}

func (m *DBservices) ValidateCookie(cookie *http.Cookie) (user models.Users, ok error, cookievalue string) {

	query := "SELECT * FROM sessions WHERE cookie = ?;"

	rows, err := m.DB.Query(query, cookie.Value)
	if err != nil {
		return user, err, ""
	}
	defer rows.Close()

	var session models.Sessions
	counter := 0

	for rows.Next() {
		if counter > 0 {
			err = errors.New("Multiple occurences of this cookie")
			return user, err, ""
		}
		counter++
		if err := rows.Scan(&session.UUID, &session.CookieValue, &session.CreationDate, &session.Expiration); err != nil {
			return user, err, ""
		}
	}

	if session.UUID == "" {
		return user, errors.New("Session with this cookie does not exist"), ""
	}

	//here we are going to check whether the session is about to end in order to refresh the token
	isending := session.Expiration.After(time.Now())                      //must return true if session active
	isending = time.Now().Add(15 * time.Minute).After(session.Expiration) //must return true if session ends within 15 minutes

	if isending {
		//now we have to refresh the session and the cookie (prolong it to another hour)
		newcookievalue, user, err := m.RefreshSessionandCookie(session, cookie)
		if err != nil {
			return user, err, ""
		}

		return user, nil, newcookievalue
	}

	query = "SELECT * FROM users WHERE uuid = ?;"

	rows, err = m.DB.Query(query, session.UUID)
	if err != nil {
		return user, err, ""
	}
	defer rows.Close()

	counter = 0
	for rows.Next() {
		if counter > 0 {
			err = errors.New("Multiple occurences of this user")
			return user, err, ""
		}
		counter++
		if err := rows.Scan(&user.UUID, &user.Mail, &user.Username, &user.Password, &user.Role, &user.CreationDate); err != nil {
			return user, err, ""
		}
	}
	return user, nil, ""
}

func (m *DBservices) RefreshSessionandCookie(session models.Sessions, cookie *http.Cookie) (newcookievalue string, user models.Users, err error) {

	m.DeleteSession(cookie.Value)

	//now we have to create a new session with a new cookie and new expiration date

	UniqueId, err := uuid.NewGen().NewV4()
	if err != nil {
		log.Println(err)
		return "", user, err
	}

	cookievalue := UniqueId.String()

	query := "INSERT INTO sessions (uuid,cookie,createdAt,expiration) VALUES (?,?,?,?);"

	duration := 16 * time.Minute
	_, err = m.DB.Exec(query, session.UUID, cookievalue, time.Now(), time.Now().Add(duration))
	if err != nil {
		return "", user, err
	}

	query = "SELECT * FROM users WHERE uuid = ?;"

	rows, err := m.DB.Query(query, session.UUID)
	if err != nil {
		return "", user, err
	}
	defer rows.Close()

	counter := 0
	for rows.Next() {
		if counter > 0 {
			err = errors.New("Multiple occurences of this user")
			return "", user, err
		}
		counter++
		if err := rows.Scan(&user.UUID, &user.Mail, &user.Username, &user.Password, &user.Role, &user.CreationDate); err != nil {
			return "", user, err
		}
	}
	return cookievalue, user, nil
}
