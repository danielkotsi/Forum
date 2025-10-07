package handlers

import (
	"bytes"
	"encoding/json"
	"fmt"
	"forum/internal/frontend/repositories"
	"log"
	"net/http"
	"strings"
)

type PostHandlers struct {
	FrontEndService *front_end_repo.FrontEndRepo
}

func (h *PostHandlers) PostStorePost(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}

	if err := r.ParseForm(); err != nil {
		w.WriteHeader(http.StatusInternalServerError)
		w.Write([]byte("could not parse form"))
	}
	var postFormValues struct {
		Title      string   `json:"title"`
		Content    string   `json:"content"`
		Categories []string `json:"categories"`
	}
	postFormValues.Title = r.Form["title"][0]
	postFormValues.Content = r.Form["content"][0]
	postFormValues.Categories = r.Form["categories"]

	data, _ := json.Marshal(postFormValues)
	resp, err := h.FrontEndService.Do(r, w, "POST", "/store-post", bytes.NewBuffer(data))
	if err == nil {
		resp.Body.Close()
	}
	http.Redirect(w, r, "/", http.StatusFound)
}

func (h *PostHandlers) PostCreateComment(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	urltocallbackend := r.URL.Path
	content := r.FormValue("content")

	data, _ := json.Marshal(content)

	r.Header.Set("Content-Type", "application/json")

	resp, err := h.FrontEndService.Do(r, w, "POST", urltocallbackend, bytes.NewBuffer(data))
	if err != nil {
		// Only real transport errors should land here
		log.Println("login proxy transport error:", err)
		http.Redirect(w, r, "/login", http.StatusFound)
		return
	}
	defer resp.Body.Close()

	// If backend returned non-200, treat as failure
	if resp.StatusCode >= 400 {
		log.Println("backend login failed status:", resp)
		http.Redirect(w, r, "/login", http.StatusFound)
		return
	}

	originurl := "/postbyid" + strings.TrimPrefix(urltocallbackend, "/create-comment")
	http.Redirect(w, r, originurl, http.StatusFound)
}

func (h *PostHandlers) PostLogin(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}

	var payload struct{ Username, Password string }
	payload.Username = r.FormValue("username")
	payload.Password = r.FormValue("password")
	// payload.Role = "user" i think that this is unused

	data, _ := json.Marshal(payload)

	// Set Content-Type for JSON
	r.Header.Set("Content-Type", "application/json")

	resp, err := h.FrontEndService.Do(r, w, "POST", "/login", bytes.NewBuffer(data))
	if err != nil {
		// Only real transport errors should land here
		log.Println("login proxy transport error:", err)
		http.Redirect(w, r, "/login", http.StatusFound)
		return
	}
	defer resp.Body.Close()

	// If backend returned non-200, treat as failure
	if resp.StatusCode >= 400 {
		log.Println("backend login failed status:", resp)
		http.Redirect(w, r, "/login", http.StatusFound)
		return
	}

	http.Redirect(w, r, "/", http.StatusFound)
}

func (h *PostHandlers) PostSignUp(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}

	var payload struct {
		Mail     string `json:"mail"`
		Username string `json:"username"`
		Password string `json:"password"`
		Role     string `json:"role"`
	}
	payload.Mail = r.FormValue("mail")
	payload.Username = r.FormValue("username")
	payload.Password = r.FormValue("password")
	payload.Role = "user"

	data, _ := json.Marshal(payload)
	resp, err := h.FrontEndService.Do(r, w, "POST", "/sign-up", bytes.NewBuffer(data))
	if err == nil {
		resp.Body.Close()
	}
	http.Redirect(w, r, "/", http.StatusFound)
}

func (h *PostHandlers) PostLogout(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	resp, err := h.FrontEndService.Do(r, w, "POST", "/logout", &bytes.Buffer{})
	if err == nil {
		resp.Body.Close()
	}
	http.Redirect(w, r, "/", http.StatusFound)
}
