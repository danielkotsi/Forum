package middleware

import (
	"log"
	"net"
	"net/http"
	"strings"
	"sync"
	"time"
)

type IPRateLimiterConfig struct {
	RequestsPerMinute float64 // tokens added per minute
	Burst             float64 // max bucket size (>= RequestsPerMinute is fine)
	TrustProxy        bool    // honor X-Forwarded-For / X-Real-IP
}

type IPRateLimiter struct {
	cfg      IPRateLimiterConfig
	limiters map[string]*rateLimiter
	mu       sync.Mutex
}

func NewIPRateLimiter(cfg IPRateLimiterConfig) *IPRateLimiter {
	// sane defaults if zero values are passed
	if cfg.RequestsPerMinute <= 0 {
		cfg.RequestsPerMinute = 100
	}
	if cfg.Burst <= 0 {
		cfg.Burst = cfg.RequestsPerMinute
	}
	return &IPRateLimiter{
		cfg:      cfg,
		limiters: make(map[string]*rateLimiter),
	}
}

func (m *IPRateLimiter) Middleware(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		ip := m.clientIP(r)

		lim := m.getLimiter(ip)
		if !lim.Allow() {
			// 429 + Retry-After helps clients back off
			w.Header().Set("Retry-After", "60")
			http.Error(w, http.StatusText(http.StatusTooManyRequests), http.StatusTooManyRequests)
			// keep logs sparse; uncomment if you want
			// log.Printf("rate limit: ip=%s", ip)
			return
		}
		next.ServeHTTP(w, r)
	})
}

func (m *IPRateLimiter) clientIP(r *http.Request) string {
	if m.cfg.TrustProxy {
		// Try X-Forwarded-For (first IP is the original)
		if xff := r.Header.Get("X-Forwarded-For"); xff != "" {
			parts := strings.Split(xff, ",")
			ip := strings.TrimSpace(parts[0])
			if net.ParseIP(ip) != nil {
				return ip
			}
		}
		// Try X-Real-IP
		if xr := r.Header.Get("X-Real-IP"); xr != "" && net.ParseIP(xr) != nil {
			return xr
		}
	}
	host, _, err := net.SplitHostPort(r.RemoteAddr)
	if err != nil {
		log.Printf("rate limiter: cannot parse remote addr %q: %v", r.RemoteAddr, err)
		return r.RemoteAddr // fallback (rare)
	}
	return host
}

func (m *IPRateLimiter) getLimiter(ip string) *rateLimiter {
	m.mu.Lock()
	defer m.mu.Unlock()

	lim, ok := m.limiters[ip]
	if !ok {
		lim = newRateLimiter(m.cfg.RequestsPerMinute, m.cfg.Burst)
		m.limiters[ip] = lim
	}
	return lim
}

// ------- token bucket --------

type rateLimiter struct {
	mu           sync.Mutex
	tokens       float64
	maxTokens    float64
	refillPerSec float64
	lastRefill   time.Time
}

func newRateLimiter(rpm, burst float64) *rateLimiter {
	return &rateLimiter{
		tokens:       burst,
		maxTokens:    burst,
		refillPerSec: rpm / 60.0,
		lastRefill:   time.Now(),
	}
}

func (l *rateLimiter) Allow() bool {
	l.mu.Lock()
	defer l.mu.Unlock()

	now := time.Now()
	elapsed := now.Sub(l.lastRefill).Seconds()
	if elapsed > 0 {
		l.tokens += elapsed * l.refillPerSec
		if l.tokens > l.maxTokens {
			l.tokens = l.maxTokens
		}
		l.lastRefill = now
	}

	if l.tokens >= 1.0 {
		l.tokens -= 1.0
		return true
	}
	return false
}
