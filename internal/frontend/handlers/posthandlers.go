package handlers

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"forum/internal/frontend/repositories"
	"forum/internal/utils"
	"io"
	"net/http"
	"os"
	"strings"
)

type PostHandlers struct {
	FrontEndService *front_end_repo.FrontEndRepo
}

func (h *PostHandlers) PostStorePost(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	if err := r.ParseMultipartForm(20); err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("could not parse form:%v", err), 500)
	}
	var postFormValues struct {
		Title      string   `json:"title"`
		Content    string   `json:"content"`
		Categories []string `json:"categories"`
		ImagePath  string   `json:"imagepath"`
	}
	postFormValues.Title = r.Form["title"][0]
	postFormValues.Content = r.Form["content"][0]
	postFormValues.Categories = r.Form["categories"]
	file, fileheader, err := r.FormFile("image")
	if err != nil {
		postFormValues.ImagePath = "null"
	} else {

		filename := fileheader.Filename
		postFormValues.ImagePath = "/postimages/" + filename
		imagedata, err := io.ReadAll(file)
		if err != nil {
			h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("could not read file :%v", err), 500)
		}

		os.WriteFile("../../static/postimages/"+filename, imagedata, 0644)
	}

	data, _ := json.Marshal(postFormValues)
	resp, err := h.FrontEndService.Do(r, w, "POST", "/store-post", bytes.NewBuffer(data))
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}
	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}

	defer resp.Body.Close()
	http.Redirect(w, r, "/posts", http.StatusFound)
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
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}
	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}

	originurl := "/postbyid" + strings.TrimPrefix(urltocallbackend, "/create-comment")
	http.Redirect(w, r, originurl, http.StatusFound)
}

func (h *PostHandlers) PostLogin(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	var payload struct{ Username, Password string }
	payload.Username = r.FormValue("username")
	payload.Password = r.FormValue("password")

	data, _ := json.Marshal(payload)

	r.Header.Set("Content-Type", "application/json")

	resp, err := h.FrontEndService.Do(r, w, "POST", "/login", bytes.NewBuffer(data))
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}
	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}

	http.Redirect(w, r, "/posts", http.StatusFound)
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
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}

	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}
	http.Redirect(w, r, "/", http.StatusFound)
}

func (h *PostHandlers) PostLogout(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	resp, err := h.FrontEndService.Do(r, w, "POST", "/logout", &bytes.Buffer{})
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}

	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}
	http.Redirect(w, r, "/", http.StatusFound)
}

func (h *PostHandlers) PostLikePostOrComment(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	urltocallbackend := r.URL.Path
	resp, err := h.FrontEndService.Do(r, w, "POST", urltocallbackend, &bytes.Buffer{})
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}

	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}
	utils.SuccessResponse(w, "Successful reaction from user", 200)
}

func (h *PostHandlers) PostDislikePostOrComment(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	urltocallbackend := r.URL.Path
	resp, err := h.FrontEndService.Do(r, w, "POST", urltocallbackend, &bytes.Buffer{})
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}

	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}
	utils.SuccessResponse(w, "Successful reaction from user", 200)
}

func (h *PostHandlers) PostSeeNotification(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	urltocallbackend := r.URL.Path
	resp, err := h.FrontEndService.Do(r, w, "POST", urltocallbackend, &bytes.Buffer{})
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}

	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}
	utils.SuccessResponse(w, "Successfully seen notification", 200)
}

func (h *PostHandlers) PostRemovePost(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		w.WriteHeader(http.StatusMethodNotAllowed)
		return
	}
	urltocallbackend := r.URL.Path
	resp, err := h.FrontEndService.Do(r, w, "POST", urltocallbackend, &bytes.Buffer{})
	if err != nil {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Backend connection error:%v", err), 500)
		return
	}

	defer resp.Body.Close()

	if resp.StatusCode >= 400 {
		h.FrontEndService.ErrorFromBackEndHtml(resp, w)
		return
	}
	utils.SuccessResponse(w, "User Successfully deleted post", 200)
}
