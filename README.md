# 🐳 DockMaster Pro — Interactive Docker & Server Learning Platform

> A cross-platform web application built with **React Native (React Native for Web)** supporting **all devices** (Desktop, Tablet, Mobile). Learn Docker connections, container networking, server port forwarding, and get real-time AI suggestions and diagnostics with a fully interactive CLI terminal simulator!

---

## 📚 Complete Docker Learning Roadmap & Handbook
For a complete, in-depth text guide covering everything from container fundamentals to production CI/CD pipelines, read our official handbook:
👉 **[DOCKER_LEARNING_GUIDE.md](./DOCKER_LEARNING_GUIDE.md)**

---

## 🌟 Key Features

### 1. 💻 Interactive Docker CLI Terminal Simulator
- **Real-time Bash & Docker Shell**:
  - Command prompt (`root@docker-sandbox:~#`) with ANSI-like colors, tab auto-completion, and command history (Up/Down arrows).
  - Keyboard shortcuts hint (`Tab: Complete`, `↑↓: History`, `Enter: Run`).
  - Simulates core Docker commands:
    - `docker run -d -p <host>:<container> --name <name> <image>`
    - `docker ps` and `docker ps -a` (with realistic formatted tabular output)
    - `docker stop`, `docker start`, `docker restart`
    - `docker rm`, `docker rm -f`, `docker rmi`
    - `docker images`, `docker pull <image>`
    - `docker logs <container>` (prints realistic web server logs for Nginx, Express, FastAPI, Postgres)
    - `docker inspect <container>` (formatted JSON with network & mount settings)
    - `docker network ls`, `docker network create <name>`
    - `docker volume ls`, `docker volume create <name>`
    - `docker compose up -d`, `docker compose down`, `docker compose ps`
    - `curl http://localhost:<port>` (actual simulated HTTP client that inspects mapped ports and returns real HTTP 200 / HTML / JSON or "Connection Refused")
  - **Quick Command Chips**: One-tap command execution for touchscreens and mobile users.

### 2. 🌐 Live Network & Topology Visualizer
- **Visual Host-to-Container Routing Map**:
  - Displays Host Ports (e.g. `:8080`, `:3000`) connected across the virtual `docker0` bridge network directly to container internal ports (`:80`, `:3000`).
  - Active container status indicators (Running 🟢 / Stopped 🔴), IP addresses (`172.17.0.x`), CPU & memory gauges.
  - **"Test HTTP" Button**: Sends a simulated HTTP request directly to the container and shows the response headers, HTML payload, and explanation of the NAT route.
  - **Docker Virtual Networks Tab**: Displays user-created bridge networks and attached containers with DNS resolution.

### 3. 🧪 6 Progressive Hands-on Guided Labs
- **Lab 1: Hello Web Server** (Run Nginx, port forward `8080:80`, curl localhost:8080).
- **Lab 2: Multi-Container Custom Networking** (Create `app-net`, connect Node API & Redis, inter-container DNS).
- **Lab 3: Port Forwarding Mastery & Port Conflicts** (Inspect logs, stop, restart, handle port collisions).
- **Lab 4: Database Storage & Volume Persistence** (Create named volumes, mount to PostgreSQL).
- **Lab 5: Full-Stack Docker Compose** (Spin up 3-tier stack: Nginx + Node Express + PostgreSQL with `docker compose up -d`).
- **Lab 6: Writing & Running Custom Code with Docker** (Build a custom `my-app` image, bind mount `$(pwd):/app`, inspect runtime, and test `:4000`).
- Automatic step validation, confetti celebrations 🎉, and XP leveling system!
- **Mobile Sub-Navigation**: On mobile screens, toggle smoothly between `Mission Steps` and the `Live Terminal`!

### 4. 🩺 Docker Doctor & Suggestion Engine
- **Instant Diagnosis for Common Connection Failures**:
  - `ERR_CONNECTION_REFUSED` on `localhost:3000` (missing `-p` or binding to `127.0.0.1` instead of `0.0.0.0`).
  - `Bind for 0.0.0.0:80 failed: port is already allocated` (port collision detection).
  - `getaddrinfo ENOTFOUND` (containers unable to reach each other by name on default bridge).
  - Container exits immediately (`Exited (0)` - PID 1 foreground issue).
  - `Cannot connect to Docker daemon (docker.sock)`.
- **Interactive Host Port Inspector**: Type any host port (or tap quick buttons: `:8080`, `:3000`, `:5432`, `:80`, `:6379`) to diagnose which container owns it and get instant fix commands!
- **Side-by-side Code Diffs**: Visual bad vs. good code comparisons for Node.js, Python, Flask, FastAPI, and Django.

### 5. ⚡ Dockerfile Server Linter & Optimizer
- Audits Dockerfiles for Node.js Express, Python FastAPI, Go, etc.
- Detects heavy base images (`:latest` vs `:alpine`), layer cache invalidation, root user security risks, and missing healthchecks.
- One-click **Auto-Optimize** button transforms the Dockerfile to production multi-stage standards.

### 6. 📖 Visual Learning Guide & Searchable Cheatsheet
- Complete illustrated chapters on Port Forwarding NAT rules, `0.0.0.0` vs `127.0.0.1`, `host.docker.internal`, and compose syntax.
- **New Chapter 6: The Master Roadmap: How to Learn Docker**.
- **New Chapter 7: Real-World Docker Practice Projects**.
- Filterable, searchable cheatsheet with real-time match counter, instant search clearing, and "Run in Terminal" actions.

### 7. 📱 Built with React Native (React Native for Web)
- Built using authentic React Native components (`View`, `Text`, `StyleSheet`, `ScrollView`, `TextInput`, `TouchableOpacity`, `useWindowDimensions`, `Platform`).
- Adapts responsively across:
  - **Mobile (< 768px)**: Stacked cards, toggleable terminal/visualizer, mobile sub-tabs for labs and doctor, touch-friendly quick keys.
  - **Tablet (768px - 1024px)**: Adaptive 2-column view with quick controls.
  - **Desktop (> 1024px)**: Full side-by-side workbench with split view terminal and live topology map.

---

## 🚀 How to Run Locally (Node.js)

The app is configured to run on `http://localhost:3000`!

To run or rebuild anytime:

```bash
# Install dependencies
npm install

# Start development server
npm run dev

# Build for production
npm run build
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

---

## 🐳 How to Connect to Docker & Build / Run This Project

> **Note:** The interactive terminal inside the DockMaster web UI is an **in-browser simulator** so it works statically (for example on Cloudflare Workers/Pages) without needing direct browser access to your local Docker socket. To build and run real containers on your computer, connect your terminal to **Docker Engine / Docker Desktop** below.

### 1. Connect Your Machine to the Docker Daemon
1. **Windows / macOS:** Open **Docker Desktop** and wait until the engine status shows **Running**.
   - **Linux:** Start the Docker service (`sudo systemctl start docker`) and ensure your user is in the `docker` group (`sudo usermod -aG docker $USER`).
2. **Verify the CLI-to-Daemon connection:**
   ```bash
   docker version
   docker info
   ```
   - If you see `failed to connect to the docker API at npipe:////./pipe/dockerDesktopLinuxEngine` (Windows) or `Cannot connect to the Docker daemon at unix:///var/run/docker.sock` (Linux/macOS), Docker Desktop / `dockerd` is not running yet. Start Docker Desktop and re-run `docker info`.

### 2. Build & Run Production Container (`Dockerfile` + `nginx.conf`)
```bash
# Build the multi-stage production image (Vite build -> Nginx Alpine)
docker build -t learn-docker .

# Run the container and map host port 8080 to container port 80
docker run -d -p 8080:80 --name learn-docker-web learn-docker
```
Open [http://localhost:8080](http://localhost:8080) in your browser.

### 3. Build & Run with Docker Compose (`docker-compose.yml`)
```bash
# Production build & run on http://localhost:8080
docker compose up -d --build

# Or run the live-reload Vite dev server on http://localhost:3000
docker compose --profile dev up --build

# Stop and remove containers
docker compose down
```
