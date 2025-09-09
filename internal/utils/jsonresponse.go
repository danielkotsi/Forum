package utils

import (
	"encoding/json"
	"log"
	"net/http"
)

// func JsonResponse(w http.ResponseWriter, str string, status int) {
//
// 	jsondata, err := json.Marshal(str)
// 	if err != nil {
// 		log.Println(err)
// 	}
// 	w.Header().Set("Content-Type", "application/json")
// 	w.WriteHeader(status)
// 	w.Write(jsondata)
// }

func JsonResponse(w http.ResponseWriter, postresponse any, status int) {

	jsondata, err := json.Marshal(postresponse)
	if err != nil {
		log.Println(err)
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	w.Write(jsondata)
}
