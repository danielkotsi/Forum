package handlers

import (
	"encoding/json"
	"forum/internal/backend/models"
	"forum/internal/backend/services"
	"forum/internal/utils"
	"log"
	"net/http"
)

type PostHandler struct {
	PostService *services.PostService
}

func (h *PostHandler) GetHome(w http.ResponseWriter, r *http.Request, user models.User) {
	if r.Method != http.MethodGet {
		utils.ErrorResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	allPosts, err := h.PostService.List(r.Context(), r)
	if err != nil {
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

func (h *PostHandler) StorePost(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		utils.ErrorResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	decoder := json.NewDecoder(r.Body)
	var posty struct {
		Username string
		Content  string
	}
	if err := decoder.Decode(&posty); err != nil {
		log.Println(err)
	}

	if err := h.PostService.Create(r.Context(), posty.Username, posty.Content); err != nil {
		utils.ErrorResponse(w, err.Error(), http.StatusInternalServerError)
		return
	}
	utils.JsonResponse(w, "Post created", 200)
}
