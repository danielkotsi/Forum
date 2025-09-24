package front_end_repo

import (
	"forum/internal/backend/models"
	"html/template"
	"io"
	"net/http"
	"time"
)

type FrontEndRepo struct {
	Client *http.Client
	Tmpl   *template.Template
	Config *models.Config
}

func NewFrontEndRepo(tmpl *template.Template, conf *models.Config) *FrontEndRepo {
	return &FrontEndRepo{
		Client: &http.Client{
			Timeout: time.Duration(conf.Durations.ClientTimeOut) * time.Duration(time.Second),
		},
		Tmpl:   tmpl,
		Config: conf,
	}
}

func (a *FrontEndRepo) api(path string) string {
	return a.Config.Api.Api_base_url + path
}

func (a *FrontEndRepo) Do(r *http.Request, w http.ResponseWriter, method, path string, body io.Reader) (*http.Response, error) {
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
