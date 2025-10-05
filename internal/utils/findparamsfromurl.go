package utils

import (
	"net/http"
	"strings"
)

func FindParamsFromURL(r *http.Request, whichparams string) (params []string) {

	urlparams := r.URL.Query().Get(whichparams)

	if urlparams != "" {
		params = strings.Split(urlparams, "_")
		return params
	}
	return nil
}
