FROM node:20-alpine AS builder
WORKDIR /app

# Install deps and build static Storybook
COPY package.json package-lock.json* ./
COPY . .
RUN npm install --no-audit --no-fund
RUN npm run build-storybook

FROM nginx:stable-alpine
COPY --from=builder /app/storybook-static /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
