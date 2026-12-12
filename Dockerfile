# Producción: compila la UI y la sirve con nginx, que además reenvía /api al servidor.
# Variable obligatoria al arrancar: BACKEND_URL (https://servidor, sin "/" al final).

FROM node:24-alpine AS build
WORKDIR /app
ENV CI=true NX_DAEMON=false
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:alpine
ENV PORT=8080
COPY deploy/nginx.conf.template /etc/nginx/templates/default.conf.template
COPY --from=build /app/dist/apps/crm/browser /usr/share/nginx/html
