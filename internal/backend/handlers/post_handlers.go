package handlers

import (
	"errors"
	"forum/internal/backend/models"
	"forum/internal/backend/services"
	"forum/internal/utils"
	"log"
	"net/http"
)

type PostHandler struct {
	PostService *services.PostService
}

func (h *PostHandler) GetHome(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		utils.ErrorResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}
	user := r.Context().Value("user").(models.User)

	allPosts, err := h.PostService.List(r.Context(), r)
	if err != nil {
		log.Println(err)
		utils.ErrorResponse(w, err.Error(), http.StatusInternalServerError)
		return
	}

	resp := models.PostResponse{
		Posts:    allPosts,
		Category: "all",
	}
	if (user == models.User{}) {
		resp.Username = "guest"
	} else {
		resp.Username = user.Username
	}

	utils.JsonResponse(w, resp, 200)
}

func (h *PostHandler) GetPostByID(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		utils.ErrorResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	Post, err := h.PostService.FindPostbyID(r.Context(), r)
	if err != nil {
		log.Println(err)
		utils.ErrorResponse(w, err.Error(), http.StatusInternalServerError)
		return
	}

	resp := Post

	utils.JsonResponse(w, resp, 200)
}

func (h *PostHandler) CreateComment(w http.ResponseWriter, r *http.Request) {

	if r.Method != http.MethodPost {
		utils.ErrorResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	user := r.Context().Value("user").(models.User)
	if (user == models.User{}) {
		utils.ErrorResponse(w, error.Error(errors.New("User Action from guest")), http.StatusInternalServerError)
		return

	}

	if err := h.PostService.CreateComment(r.Context(), r, user); err != nil {
		log.Println(err)
		utils.ErrorResponse(w, err.Error(), http.StatusInternalServerError)
		return
	}
	utils.JsonResponse(w, "Comment Successfully created", 200)
}
func (h *PostHandler) StorePost(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		utils.ErrorResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	user := r.Context().Value("user").(models.User)
	if (user == models.User{}) {
		utils.ErrorResponse(w, error.Error(errors.New("User Action from guest")), http.StatusInternalServerError)
		return

	}
	if err := h.PostService.CreatePost(r.Context(), r, user); err != nil {
		log.Println(err)
		utils.ErrorResponse(w, err.Error(), http.StatusInternalServerError)
		return
	}
	utils.JsonResponse(w, "Post created", 200)
}
