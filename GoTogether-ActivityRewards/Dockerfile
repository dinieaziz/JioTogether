# Stage 1: Build the Go application
FROM golang:1.24-alpine AS builder

# Set the working directory inside the container
WORKDIR /app

# Copy Go module files and download dependencies
COPY go.mod go.sum ./
RUN go mod download

# Copy the application source code
COPY . .

# Generate Swagger documentation
RUN go install github.com/swaggo/swag/cmd/swag@latest
RUN swag init

# Build the Go application
RUN go build -tags=viper_bind_struct -o activityrewards .

# Stage 2: Create a lightweight container to run the app
FROM alpine:latest

WORKDIR /root/

# Copy the compiled Go binary and Swagger docs from the builder stage
COPY --from=builder /app/activityrewards .
COPY --from=builder /app/docs ./docs

# Expose the application port
EXPOSE 8080

# Run the Go application
CMD ["./activityrewards"]
