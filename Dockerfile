# --- Étape 1 : Build de l'application React ---
FROM node:lts-alpine AS build
WORKDIR /app

COPY package*.json ./
RUN npm install

# Adresse de l'API, fournie au moment du build par Dokploy
ARG VITE_API_BASE_URL
ENV VITE_API_BASE_URL=$VITE_API_BASE_URL

COPY . .
RUN npm run build

# --- Étape 2 : Service des fichiers statiques avec NGINX ---
FROM nginx:alpine
COPY nginx/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
