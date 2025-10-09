package front_end_repo

import (
	"encoding/json"
	"fmt"
	"forum/internal/backend/models"
	"html/template"
	"io"
	"log"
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

func (a *FrontEndRepo) FrontEndServerErrorwithHTML(w http.ResponseWriter, err error, status int) error {
	log.Println(err)
	w.WriteHeader(500)
	_ = a.Tmpl.ExecuteTemplate(w, "error.page.html", err)
	return nil
}
func (a *FrontEndRepo) ErrorFromBackEndHtml(resp *http.Response, w http.ResponseWriter) error {
	log.Printf("Backend returned error status: %d", resp.StatusCode)
	w.WriteHeader(resp.StatusCode)

	data, err := io.ReadAll(resp.Body)
	if err != nil {
		a.FrontEndServerErrorwithHTML(w, fmt.Errorf("Error reading response:%v", err), 500)
		return err
	}
	var newerror string
	if err := json.Unmarshal(data, &newerror); err != nil {
		log.Println(err)
		w.WriteHeader(http.StatusInternalServerError)
		a.Tmpl.ExecuteTemplate(w, "error.page.html", err)
		return err
	}
	log.Println("Backend returned error:", newerror)
	err = a.Tmpl.ExecuteTemplate(w, "error.page.html", newerror)
	if err != nil {
		log.Println(err)
		return err
	}
	return nil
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

	for _, v := range resp.Header.Values("Set-Cookie") {
		w.Header().Add("Set-Cookie", v)
	}

	return resp, nil
}
