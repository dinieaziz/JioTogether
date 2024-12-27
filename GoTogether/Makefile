.PHONY: lint fmt run docs build

lint:
	go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
	golangci-lint run

fmt:
	go fmt ./...

run:
	make docs
	go run main.go

build:
	go build -mod=vendor

docs:
	swag init