# Stage 1: Build ứng dụng
FROM node:24-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

# Stage 2: Production runtime image
FROM node:24-alpine AS production
WORKDIR /app

ENV NODE_ENV=production

COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist

# Tạo thư mục uploads để mount volume lưu ảnh
RUN mkdir -p /app/uploads

EXPOSE 8000

CMD ["node", "dist/main.js"]