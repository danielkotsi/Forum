package frontend

import (
	"html/template"
	"io"
	"net/http"
	"time"
)

type App struct {
	BackendBaseURL string
	Client         *http.Client
	Tmpl           *template.Template
}

func New(backend string, tmpl *template.Template) *App {
	return &App{
		BackendBaseURL: backend,
		Client: &http.Client{
			Timeout: 10 * time.Second,
		},
		Tmpl: tmpl,
	}
}

// helper to build backend API URL
func (a *App) api(path string) string {
	return a.BackendBaseURL + path
}

func (a *App) Do(r *http.Request, w http.ResponseWriter, method, path string, body io.Reader) (*http.Response, error) {
	req, err := http.NewRequest(method, a.api(path), body)
	if err != nil {
		return nil, err
	}

	if v := r.Header.Get("Content-Type"); v != "" {
		req.Header.Set("Content-Type", v)
	}
	if v := r.Header.Get("Accept"); v != "" {
		req.Header.Set("Accept", v)
	}

	for _, c := range r.Cookies() {
		req.AddCookie(c)
	}

	resp, err := a.Client.Do(req)
	if err != nil {
		return nil, err
	}

	// Forward backend Set-Cookie → browser, but DO NOT forward Content-Type here
	for _, v := range resp.Header.Values("Set-Cookie") {
		w.Header().Add("Set-Cookie", v)
	}

	return resp, nil
}
