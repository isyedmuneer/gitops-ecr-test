# Stage 1: Build/Preparation Stage
FROM alpine:3.19 AS builder
WORKDIR /build
COPY index.html .
# Yahan aap koi bhi build process ya linting run kar sakte hain

# Stage 2: Production Stage (Final Lean Image)
FROM nginx:1.25-alpine
COPY --from=builder /build/index.html /usr/share/nginx/html/index.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]