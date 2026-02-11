# Stage 1: Build Go binary
FROM golang:1.24-alpine AS builder

WORKDIR /app

LABEL author="AOKUTU" version="1.0" description="Simple Go web server"

# Copy everything (source + go.mod)
COPY . .

# Build binary
RUN go build -o my-go-webserver .

# Stage 2: Minimal runtime image
FROM alpine:latest

WORKDIR /app

# Copy binary and templates from builder
COPY --from=builder /app/my-go-webserver .
COPY --from=builder /app/templates ./templates

COPY --from=builder /app/banners ./banners

EXPOSE 8080

# Run the server
CMD ["./my-go-webserver"]
