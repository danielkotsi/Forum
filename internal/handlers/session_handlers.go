package handlers

import (
	"encoding/json"
	"forum/internal/services"
	"forum/internal/utils"
	"log"
	"net/http"
)

type SessionHandler struct {
	SessionService *services.SessionService
	UserService    *services.UserService
}

func (h *SessionHandler) LoginUser(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		utils.JsonResponse(w, "Method not allowed", http.StatusBadRequest)
		return
	}

	decoder := json.NewDecoder(r.Body)
	var userInput struct {
		Username string `json:"username"`
		Password string `json:"password"`
	}
	if err := decoder.Decode(&userInput); err != nil {
		log.Println(err)
	}

	user, err := h.UserService.ValidateCredentials(r.Context(), userInput.Username, userInput.Password)
	if err != nil {
		utils.JsonResponse(w, "invalid login", http.StatusUnauthorized)
		return
	}

	cookieValue, err := h.SessionService.CreateOrGet(r.Context(), user.UUID)
	if err != nil {
		http.Error(w, "session error", 500)
		return
	}

	http.SetCookie(w, &http.Cookie{
		Name:     "example",
		Value:    cookieValue,
		Path:     "/",
		HttpOnly: true,
		MaxAge:   900,
	})

	utils.JsonResponse(w, "User Logged In", 200)
}

func (h *SessionHandler) LogoutUser(w http.ResponseWriter, r *http.Request) {
	cookie, _ := r.Cookie("example")
	if cookie != nil {
		if err := h.SessionService.DeleteByCookie(r.Context(), cookie.Value); err != nil {
			log.Println(err)
		}
		cookie.MaxAge = -1
		http.SetCookie(w, cookie)
	}
}
