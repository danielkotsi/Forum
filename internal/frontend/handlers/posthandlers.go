package handlers

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"forum/internal/frontend/repositories"
	"forum/internal/utils"
	"log"
	"net/http"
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

	data, err, status := h.FrontEndService.GetFormData(r)
	if err != nil {
		log.Println(err)
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Error Getting Post Data from request :%v", err), status)
	}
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
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}
	urltocallbackend := r.URL.Path
	content := r.FormValue("comment-content")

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
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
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
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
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
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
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
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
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
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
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
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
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

func (h *PostHandlers) PostRemoveComment(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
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
	utils.SuccessResponse(w, "User Successfully deleted comment", 200)
}

func (h *PostHandlers) PostEditPost(w http.ResponseWriter, r *http.Request) {
	urltocallbackend := r.URL.Path
	if r.Method != http.MethodPost {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	data, err, status := h.FrontEndService.GetFormData(r)
	if err != nil {
		log.Println(err)
		h.FrontEndService.FrontEndServerErrorwithHTML(w, fmt.Errorf("Error Getting Data from Request :%v", err), status)
		return
	}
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

	defer resp.Body.Close()
	utils.SuccessResponse(w, "Post was successfully editted", 200)
}

func (h *PostHandlers) PostEditComment(w http.ResponseWriter, r *http.Request) {
	urltocallbackend := r.URL.Path
	if r.Method != http.MethodPost {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}
	content := r.FormValue("comment-content")

	data, _ := json.Marshal(content)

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

	utils.SuccessResponse(w, "Comment was successfully editted", 200)
}
