# Building Stage
FROM node:current-alpine3.22 AS builder
WORKDIR /app
COPY ./package*.json ./
RUN npm ci --omit=dev #inply the install only production dependencies
COPY . .
RUN npm run build

# Container Stage
FROM nginx:alpine
WORKDIR /app
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g","daemon off;"]
