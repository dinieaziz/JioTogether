.PHONY: lint fmt run docs build

lint:
	go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
	golangci-lint run

fmt:
	go fmt ./...

run:
	make docs
	go run -tags=viper_bind_struct main.go

build:
	go build -tags=viper_bind_struct

docs:
	swag init