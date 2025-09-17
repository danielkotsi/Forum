package frontend

import (
	"encoding/json"
	"forum/internal/backend/models"
	"io"
	"log"
	"net/http"
)

func (a *App) GetHome(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		w.WriteHeader(http.StatusBadRequest)
		return
	}

	resp, err := a.Do(r, w, "GET", "/", nil)
	if err != nil {
		log.Println("Backend connection error:", err)
		// Render empty home page when backend is unavailable
		_ = a.Tmpl.ExecuteTemplate(w, "home.page.html", map[string]models.PostResponse{"Homeresponse": models.PostResponse{}})
		return
	}
	defer resp.Body.Close()

	// Check if backend returned an error status
	if resp.StatusCode >= 400 {
		log.Printf("Backend returned error status: %d", resp.StatusCode)
		_ = a.Tmpl.ExecuteTemplate(w, "home.page.html", map[string]models.PostResponse{"Homeresponse": models.PostResponse{}})
		return
	}

	data, err := io.ReadAll(resp.Body)
	if err != nil {
		log.Println("Error reading response:", err)
		w.WriteHeader(500)
		return
	}

	var home models.PostResponse
	if err := json.Unmarshal(data, &home); err != nil {
		log.Printf("JSON parse error: %v, received data: %s", err, string(data))
		// Render empty home page when JSON is invalid
		_ = a.Tmpl.ExecuteTemplate(w, "home.page.html", map[string]models.PostResponse{"Homeresponse": models.PostResponse{}})
		return
	}

	if err := a.Tmpl.ExecuteTemplate(w, "home.page.html", map[string]models.PostResponse{"Homeresponse": home}); err != nil {
		log.Println(err)
	}
}

func (a *App) GetCreatePost(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	_ = a.Tmpl.ExecuteTemplate(w, "createpost.page.html", nil)
}

func (a *App) GetLoginPage(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	_ = a.Tmpl.ExecuteTemplate(w, "login.page.html", nil)
}

func (a *App) GetSignUpPage(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	_ = a.Tmpl.ExecuteTemplate(w, "signup.page.html", nil)
}

func (a *App) GetUserHome(w http.ResponseWriter, r *http.Request) {
	// TODO: implement once you define a user home page
}

// GetAuthStatus checks if user is authenticated by calling backend
func (a *App) GetAuthStatus(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}

	resp, err := a.Do(r, w, "GET", "/auth-status", nil)
	if err != nil {
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusInternalServerError)
		w.Write([]byte(`{"isAuthenticated": false, "error": "backend unavailable"}`))
		return
	}
	defer resp.Body.Close()

	// Forward the JSON response from backend
	data, err := io.ReadAll(resp.Body)
	if err != nil {
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusInternalServerError)
		w.Write([]byte(`{"isAuthenticated": false, "error": "read error"}`))
		return
	}

	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(resp.StatusCode)
	w.Write(data)
}
