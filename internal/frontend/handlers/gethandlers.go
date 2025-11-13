package handlers

import (
	"encoding/json"
	"errors"
	"fmt"
	"forum/internal/backend/models"
	"forum/internal/frontend/repositories"
	"forum/internal/utils"
	"io"
	"net/http"
	"strings"
)

type GetHandlers struct {
	FrontEndService *front_end_repo.FrontEndRepo
}

func (h *GetHandlers) GetLanding(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	urltocallBackEnd := "/"
	if r.Method != http.MethodGet {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	r.ParseForm()
	category, hascategories := r.Form["categories"]
	if hascategories {
		urltocallBackEnd += "?category=" + strings.Join(category, "_")
	}

	resp, err := h.FrontEndService.Do(r, w, "GET", urltocallBackEnd, nil)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}
	defer resp.Body.Close()
	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}

	data, err := io.ReadAll(resp.Body)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Error reading response:%v", err), 500)
		return
	}

	var home models.PostResponse
	if err := json.Unmarshal(data, &home); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("JSON parse error: %v, received data: %s", err, string(data)), 500)
		return
	}

	if err := h.FrontEndService.Tmpl.ExecuteTemplate(w, "landing.page.html", map[string]models.PostResponse{"Homeresponse": home}); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, err, 500)
	}
}
func (h *GetHandlers) GetProfile(w http.ResponseWriter, r *http.Request) {
	urltocallBackEnd := "/profile"
	if r.Method != http.MethodGet {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	resp, err := h.FrontEndService.Do(r, w, "GET", urltocallBackEnd, nil)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}
	defer resp.Body.Close()
	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}

	data, err := io.ReadAll(resp.Body)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Error reading response:%v", err), 500)
		return
	}

	var profile models.ProfileResponse
	if err := json.Unmarshal(data, &profile); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("JSON parse error: %v, received data: %s", err, string(data)), 500)
		return
	}

	utils.ReversePosts(&profile.LikedPosts)
	utils.ReversePosts(&profile.CreatedPosts)
	for _, j := range profile.Activities {
		fmt.Println(j.CreationDate)
	}
	if err := h.FrontEndService.Tmpl.ExecuteTemplate(w, "profile.page.html", map[string]models.ProfileResponse{"profileresponse": profile}); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, err, 500)
	}
}
func (h *GetHandlers) GetHome(w http.ResponseWriter, r *http.Request) {
	urltocallBackEnd := "/"
	if r.Method != http.MethodGet {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	r.ParseForm()
	category, hascategories := r.Form["categories"]
	if hascategories {
		urltocallBackEnd += "?category=" + strings.Join(category, "_")
	}

	resp, err := h.FrontEndService.Do(r, w, "GET", urltocallBackEnd, nil)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}
	defer resp.Body.Close()
	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}

	data, err := io.ReadAll(resp.Body)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Error reading response:%v", err), 500)
		return
	}

	var home models.PostResponse
	if err := json.Unmarshal(data, &home); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("JSON parse error: %v, received data: %s", err, string(data)), 500)
		return
	}

	utils.ReversePosts(&home.Posts)
	if err := h.FrontEndService.Tmpl.ExecuteTemplate(w, "home.page.html", map[string]models.PostResponse{"Homeresponse": home}); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, err, 500)
	}
}

func (h *GetHandlers) GetPostbyID(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	urltocallBackEnd := r.URL.Path
	resp, err := h.FrontEndService.Do(r, w, "GET", urltocallBackEnd, nil)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}
	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}
	data, err := io.ReadAll(resp.Body)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Error reading response:%v", err), 500)
		return
	}

	var postbyid models.PostByIdResponse
	if err := json.Unmarshal(data, &postbyid); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("JSON parse error: %v, received data: %s", err, string(data)), 500)
		return
	}

	if err := h.FrontEndService.Tmpl.ExecuteTemplate(w, "postbyid.page.html", map[string]models.PostByIdResponse{"Response": postbyid}); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, err, 500)
	}
}
func (h *GetHandlers) GetCreatePost(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}
	err := h.FrontEndService.Tmpl.ExecuteTemplate(w, "createpost.page.html", nil)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, err, 500)
	}
}

func (h *GetHandlers) GetLoginPage(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}
	err := h.FrontEndService.Tmpl.ExecuteTemplate(w, "login.page.html", nil)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, err, 500)
	}
}

func (h *GetHandlers) GetSignUpPage(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}
	err := h.FrontEndService.Tmpl.ExecuteTemplate(w, "signup.page.html", nil)
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, err, 500)
	}
}

// func (h *GetHandlers) GetUserHome(w http.ResponseWriter, r *http.Request) {
// }
//
// // GetAuthStatus checks if user is authenticated by calling backend
// func (h *GetHandlers) GetAuthStatus(w http.ResponseWriter, r *http.Request) {
// 	if r.Method != http.MethodGet {
// 		w.WriteHeader(http.StatusMethodNotAllowed)
// 		return
// 	}
//
// 	resp, err := h.FrontEndService.Do(r, w, "GET", "/auth-status", nil)
// 	if err != nil {
// 		w.Header().Set("Content-Type", "application/json")
// 		w.WriteHeader(http.StatusInternalServerError)
// 		w.Write([]byte(`{"isAuthenticated": false, "error": "backend unavailable"}`))
// 		return
// 	}
// 	defer resp.Body.Close()
//
// 	// Forward the JSON response from backend
// 	data, err := io.ReadAll(resp.Body)
// 	if err != nil {
// 		w.Header().Set("Content-Type", "application/json")
// 		w.WriteHeader(http.StatusInternalServerError)
// 		w.Write([]byte(`{"isAuthenticated": false, "error": "read error"}`))
// 		return
// 	}
//
// 	w.Header().Set("Content-Type", "application/json")
// 	w.WriteHeader(resp.StatusCode)
// 	w.Write(data)
// }
