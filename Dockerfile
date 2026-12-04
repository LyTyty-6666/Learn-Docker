# syntax=docker/dockerfile:1

# ---- Stage 1: Install dependencies (cached unless package*.json changes) ----
FROM node:22-alpine AS deps
WORKDIR /app

# --ignore-scripts skips package.json's "postinstall" ("npm run build") before
# source files are copied, while optional Linux musl binaries are installed normally.
COPY package*.json ./
RUN npm ci --ignore-scripts

# ---- Optional Stage: Development server with live reload ----
FROM deps AS dev
COPY . .
EXPOSE 3000
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]

# ---- Stage 2: Build production Vite bundle ----
FROM deps AS builder
COPY . .
RUN npm run build

# ---- Stage 3: Serve static SPA bundle with Nginx ----
FROM nginx:alpine AS runtime

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/ >/dev/null || exit 1

CMD ["nginx", "-g", "daemon off;"]
