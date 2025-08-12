package utils

import (
	"encoding/json"
	"log"
	"net/http"
)

func StringJsonResponse(w http.ResponseWriter, str string, status int) {

	jsondata, err := json.Marshal(str)
	if err != nil {
		log.Println(err)
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	w.Write(jsondata)
}
