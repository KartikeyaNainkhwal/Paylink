FROM node:18-alpine
WORKDIR /usr/src/app
COPY package.json package-lock.json* ./
RUN npm install --no-audit --no-fund --production
COPY . .
EXPOSE 3006
CMD ["node", "index.js"]
