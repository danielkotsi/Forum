package handlers

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	front_end_repo "forum/internal/frontend/repositories"
	"io"
	"log"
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

	// Read the request body
	body, err := io.ReadAll(r.Body)
	if err != nil {
		log.Println("Error reading request body:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusBadRequest)
		json.NewEncoder(w).Encode(map[string]any{
			"success":  false,
			"verified": false,
		})
		return
	}
	defer r.Body.Close()

	log.Println("Frontend received login request, proxying to backend...")

	// Proxy to backend
	resp, err := h.FrontEndService.Do(r, w, "POST", "/login", bytes.NewReader(body))
	if err != nil {
		log.Println("Backend connection error:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(map[string]any{
			"success":  false,
			"verified": false,
		})
		return
	}
	defer resp.Body.Close()

	log.Printf("Backend responded with status: %d\n", resp.StatusCode)

	// Read backend response
	responseBody, err := io.ReadAll(resp.Body)
	if err != nil {
		log.Println("Error reading backend response:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(map[string]any{
			"success":  false,
			"verified": false,
		})
		return
	}

	log.Printf("Backend response body: %s\n", string(responseBody))

	// Forward backend response to client
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(resp.StatusCode)
	w.Write(responseBody)
}

func (h *PostHandlers) PostResendVerification(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		h.FrontEndService.FrontEndServerErrorwithHTML(w, errors.New("Method Not Allowed"), 405)
		return
	}

	body, err := io.ReadAll(r.Body)
	if err != nil {
		log.Println("Error reading request body:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusBadRequest)
		json.NewEncoder(w).Encode(map[string]any{
			"success":  false,
			"verified": false,
			"resend":   true,
		})
		return
	}
	defer r.Body.Close()

	resp, err := h.FrontEndService.Do(r, w, "POST", "/resend-verification", bytes.NewReader(body))
	if err != nil {
		log.Println("Backend connection error:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(map[string]any{
			"success":  false,
			"verified": false,
			"resend":   true,
		})
		return
	}
	defer resp.Body.Close()

	responseBody, err := io.ReadAll(resp.Body)
	if err != nil {
		log.Println("Error reading backend response:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(map[string]any{
			"success":  false,
			"verified": false,
			"resend":   true,
		})
		return
	}

	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(resp.StatusCode)
	w.Write(responseBody)
}

func (h *PostHandlers) PostSignUp(w http.ResponseWriter, r *http.Request) {
	// Read the request body
	body, err := io.ReadAll(r.Body)
	if err != nil {
		log.Println("Error reading request body:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusBadRequest)
		json.NewEncoder(w).Encode(map[string]interface{}{
			"success": false,
			"errors":  []string{"Failed to read request"},
		})
		return
	}
	defer r.Body.Close()

	log.Println("Frontend received signup request, proxying to backend...")

	// Proxy to backend
	resp, err := h.FrontEndService.Do(r, w, "POST", "/signup", bytes.NewReader(body))
	if err != nil {
		log.Println("Backend connection error:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(map[string]interface{}{
			"success": false,
			"errors":  []string{"Backend server unavailable"},
		})
		return
	}
	defer resp.Body.Close()

	log.Printf("Backend responded with status: %d\n", resp.StatusCode)

	// Read backend response
	responseBody, err := io.ReadAll(resp.Body)
	if err != nil {
		log.Println("Error reading backend response:", err)
		w.Header().Set("Content-Type", "application/json")
		w.WriteHeader(http.StatusInternalServerError)
		json.NewEncoder(w).Encode(map[string]interface{}{
			"success": false,
			"errors":  []string{"Failed to process response"},
		})
		return
	}

	log.Printf("Backend response body: %s\n", string(responseBody))

	// Forward backend response to client
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(resp.StatusCode)
	w.Write(responseBody)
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

func (h *PostHandlers) PostLikePost(w http.ResponseWriter, r *http.Request) {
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
	urltoredirect := fmt.Sprintf("/posts#%v", strings.TrimPrefix(r.URL.Path, "/like-post/"))
	http.Redirect(w, r, urltoredirect, http.StatusFound)
}

func (h *PostHandlers) PostDislikePost(w http.ResponseWriter, r *http.Request) {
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
	urltoredirect := fmt.Sprintf("/posts#%v", strings.TrimPrefix(r.URL.Path, "/dislike-post/"))
	http.Redirect(w, r, urltoredirect, http.StatusFound)
}
