package main

import (
	"crypto/tls"
	"html/template"
	"log"
	"net/http"
	"time"

	"forum/internal/frontend"
	"forum/internal/middleware"
)

func main() {
	// TLS
	cert, err := tls.LoadX509KeyPair("../../certification/server.crt", "../../certification/server.key")
	if err != nil {
		log.Fatalf("failed to load cert/key: %v", err)
	}
	tlsCfg := &tls.Config{Certificates: []tls.Certificate{cert}}

	// Templates
	tmpl := template.Must(template.ParseGlob("../../assets/templates/*.page.html"))

	// Frontend app
	app := frontend.New("http://localhost:8080", tmpl)

	// Routes
	mux := app.Routes()

	// Rate limiter middleware (moved to internal/middleware)
	rl := middleware.NewIPRateLimiter(middleware.IPRateLimiterConfig{
		RequestsPerMinute: 100,
		Burst:             100,
		TrustProxy:        true, // set false if not behind a proxy
	})
	handler := rl.Middleware(mux)

	srv := &http.Server{
		Addr:         ":3000",
		Handler:      handler,
		TLSConfig:    tlsCfg,
		ReadTimeout:  10 * time.Second,
		WriteTimeout: 15 * time.Second,
		IdleTimeout:  60 * time.Second,
	}

	log.Println("client listening on https://localhost:3000")
	log.Fatal(srv.ListenAndServeTLS("", ""))
}
