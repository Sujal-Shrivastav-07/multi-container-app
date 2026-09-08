# Multi-Container-App

A Todo list web app (Node.js + Express + EJS) backed by MongoDB, orchestrated
as two containers with Docker Compose.

## Features

- 📝 Simple Todo list — add, view, and manage tasks
- 🗄️ MongoDB database running as its own container
- 🔁 Live-reload in development (`nodemon` + `livereload`)
- 🐳 Two-service Docker Compose setup: app + database
- 🔗 App connects to the database over Docker's internal network (no manual IP/config needed)

## Tech Stack

Node.js · Express · EJS · MongoDB (Mongoose) · Docker / Docker Compose

## Project Structure

```
multi-container-app/
├── compose.yaml              # two services: todo-app, todo-database
└── app/
    ├── Dockerfile              # builds the Node.js app image
    ├── server.js                # Express entry point
    ├── config/
    │   └── keys.js               # MongoDB connection string
    ├── models/
    │   └── Todo.js                # Mongoose schema
    ├── routes/
    │   └── front.js                # app routes
    ├── views/
    │   └── todos.ejs                # EJS template
    └── package.json
```

---

## How to run — exact steps (Docker Desktop)

**Prerequisite:** [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running.

1. Open a terminal, then clone the repo:
   ```bash
   git clone https://github.com/Sujal-Shrivastav-07/multi-container-app.git
   ```
2. Move into the project folder:
   ```bash
   cd multi-container-app
   ```
3. Build and start both containers:
   ```bash
   docker compose up --build
   ```
4. Open your browser and go to:
   ```
   http://localhost:1005
   ```
   Your Todo app will load successfully.

**Where to run each command:** all of the above run from a regular terminal
(PowerShell, Terminal, or the terminal inside VS Code) — **not** inside Docker
Desktop's GUI. Docker Desktop just needs to be open and running in the
background so the `docker` CLI has an engine to talk to. `docker compose up`
will show you the build logs; once both containers are listed as **Running**
(either in this terminal or in Docker Desktop's **Containers** tab), the app
is live at `localhost:1005`.

To stop the containers:
```bash
docker compose down
```

To use a different host port, edit the `ports:` line under `todo-app` in
`compose.yaml`.

## A note on the ports

The application inside the container listens on port `3000`. Docker publishes it as
`1005:3000`, meaning **host port 1005 → container port 3000**. Live reload is
published as `1006:35729`, and MongoDB is published as `1007:27017`. Internal
application-to-database communication still uses the Docker service name
`todo-database:27017`.

## Verifying the containers

```bash
docker ps                              # confirm todo-app and todo-database are both running
curl -I http://localhost:1005          # should return HTTP 200
```

## Pushing this project to GitHub

If you're starting from this local folder instead of cloning:

```bash
cd multi-container-app
git init
git add .
git commit -m "Initial commit: Multi-container Todo app with Docker"
git branch -M main
git remote add origin https://github.com/Sujal-Shrivastav-07/multi-container-app.git
git push -u origin main
```

## Notes for the practical report

- **Two-service architecture:** `todo-app` (Node/Express) and `todo-database`
  (official `mongo:6` image) run as separate containers, connected over
  Docker Compose's default internal network.
- **Service discovery:** the app connects to Mongo using the service name
  `todo-database` as the hostname (see `config/keys.js`) — Docker Compose
  resolves this automatically, no IP addresses needed.
- **`depends_on`:** ensures `todo-database` starts before `todo-app` tries to
  connect to it.
- **Ports:** app `1001` (host) → `3000` (container); MongoDB `1003` (host) → `27017` (container); the app’s live-reload port is `1002` (host) → `35729` (container); MongoDB `27017` (container)
  container, standard Mongo port).

## Automated Docker verification (Windows PowerShell)

```powershell
.\verify-docker.ps1
```

The script rebuilds the stack and checks the Todo app on host port `1001`.
