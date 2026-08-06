# syntax=docker/dockerfile:1
FROM node:22-alpine AS build

ARG APP_VERSION=development
ENV NODE_ENV=production \
    APP_HOME=/opt/abstractica

WORKDIR ${APP_HOME}
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY . .
EXPOSE 3000
USER node

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget --quiet --spider http://localhost:3000/health || exit 1

CMD ["node", "server.js"]
