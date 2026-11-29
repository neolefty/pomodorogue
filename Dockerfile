# Container build for PR previews (see neolefty/officer-votes scripts/preview).
# Production does not use this: it is a static site built by scripts/deploy.sh.
FROM node:24-alpine AS build
RUN corepack enable
WORKDIR /app
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile
COPY . .
RUN pnpm build

# Tiny static server; previews are fronted by the host's Caddy for TLS.
FROM caddy:2-alpine
COPY --from=build /app/dist /srv
EXPOSE 8080
CMD ["caddy", "file-server", "--root", "/srv", "--listen", ":8080"]
