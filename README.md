# Forum Project

**Forum** is a web-based application built in **Golang**, using **SQLite** for storage, and HTML/CSS/JavaScript for the frontend. It is fully containerized using **Docker Compose**.

---

## 📁 Project Structure

```
├── README.md
├── assets/
│   ├── migrations/posts.sql
│   └── templates/*.html
├── certification/ (SSL certificates)
├── cmd/
│   ├── app/Dockerfile & main.go
│   └── client/Dockerfile & main.go
├── docker-compose.yml
├── docker-helper.sh
├── forum_config.json
├── go.mod & go.sum
├── internal/ (backend/frontend logic, handlers, models, services, utils)
├── podman-helper.sh
└── static/ (CSS, JS, images)
```

---

## 📦 Requirements

* Docker
* Docker Compose
* `.env` file in project root

---

## 🚀 Running the Forum

Start the forum using the helper script or directly with Docker Compose:

```bash
# Using the helper script
./docker-helper.sh start

# Or manually
docker compose up -d --build
```

### Services

* **Frontend:** [https://localhost:3000](https://localhost:3000)
* **Backend:** [http://localhost:8080](http://localhost:8080)

The frontend communicates internally with the backend via Docker networking (`http://backend:8080`).

---

## 🛠 Docker Helper Script Commands

```bash
./docker-helper.sh [COMMAND]
```

| Command | Description                            |
| ------- | -------------------------------------- |
| start   | Start the forum (builds if needed)     |
| stop    | Stop the forum (data preserved)        |
| restart | Restart the forum                      |
| rebuild | Rebuild and restart after code changes |
| logs    | Show logs (follow mode)                |
| status  | Show container and volume status       |
| backup  | Backup the database                    |
| restore | Restore database from latest backup    |
| clean   | Remove everything including data       |
| shell   | Open a shell in the container          |
| health  | Check container health                 |
| help    | Show this help message                 |

---

## 🔁 Rebuilding After Changes

```bash
./docker-helper.sh rebuild
```

---

## 🗂 Volume Mounts

* `./data:/app/data` → Persistent database
* `./static/postimages:/app/static/postimages` → Shared images

---

## 🧹 Cleanup

```bash
./docker-helper.sh clean
```

Deletes all containers, images, and volumes.

---

## 🔍 Common Commands

```bash
docker compose ps            # View running containers
docker compose logs -f       # Follow logs
docker compose exec backend sh  # Shell into backend
docker compose exec frontend sh # Shell into frontend
```

---

## ⚙ Environment

All environment variables are managed via the `.env` file and extended in `docker-compose.yml`.

---

## 🔐 SSL Certificates

Located in `certification/`, used for secure HTTPS connections for the frontend and backend.
