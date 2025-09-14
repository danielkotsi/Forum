package main

import (
	"crypto/tls"
	"log"
	"net/http"
)

func main() {
	ipLimiter := NewIPRateLimiter()
	cert, err := tls.LoadX509KeyPair("../../certification/server.crt", "../../certification/server.key")
	if err != nil {
		log.Fatal("Failed to load X509 key pair: %v", err)
	}

	config := &tls.Config{
		Certificates: []tls.Certificate{cert},
	}

	srv := http.Server{
		Addr:      ":3000",
		Handler:   ipLimiter.RateLimiterMiddleware((routes())),
		TLSConfig: config,
	}

	log.Println("Listening on port :3000")
	srv.ListenAndServeTLS("", "")
}
