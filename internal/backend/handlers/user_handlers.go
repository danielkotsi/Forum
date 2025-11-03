package handlers

import (
	"encoding/json"
	"forum/internal/backend/models"
	"forum/internal/backend/services"
	"forum/internal/utils"
	"log"
	"net/http"
)

type UserHandler struct {
	UserService *services.UserService
}

func (h *UserHandler) CreateUser(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		utils.JsonResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	decoder := json.NewDecoder(r.Body)
	var newUser struct {
		Mail     string `json:"mail"`
		Username string `json:"username"`
		Password string `json:"password"`
		Role     string `json:"role"`
	}
	if err := decoder.Decode(&newUser); err != nil {
		log.Println(err)
	}

	if err := h.UserService.Register(r.Context(), newUser.Mail, newUser.Username, newUser.Password, newUser.Role); err != nil {
		utils.JsonResponse(w, err.Error(), http.StatusInternalServerError)
		return
	}

	utils.JsonResponse(w, "User created", 200)
}

func (h *UserHandler) GetProfile(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodGet {
		utils.JsonResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}
	user, err := h.UserService.GetProfile(r.Context(), r)
	if err != nil {
		log.Println(err)
		utils.JsonResponse(w, err.Error(), http.StatusInternalServerError)
		return
	}

	var resp models.ProfileResponse

	resp.Username = user.Username
	resp.Notifications = user.Notifications
	resp.Activities = user.Activities
	resp.LikedPosts = user.LikedPosts
	resp.CreatedPosts = user.CreatedPosts
	h.UserService.CountUnseenNotifications(&resp)

	utils.JsonResponse(w, resp, 200)
}

func (h *UserHandler) SeeNotification(w http.ResponseWriter, r *http.Request) {

	if r.Method != http.MethodPost {
		utils.JsonResponse(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	err := h.UserService.SeeNotification(r.Context(), r)
	if err != nil {
		log.Println(err)
		utils.JsonResponse(w, err.Error(), http.StatusInternalServerError)
		return
	}
	utils.JsonResponse(w, "Notification Seen Successfully", 200)
}
