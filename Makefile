##Makefile for go based knowledge desk application using RAG
.PHONY:  build test lint vet fmt tidy run-api run-worker
build:
	go build -o bin/ ./cmd/...
test:
	go test  -race -count=1 ./...
run:
	go run 
run-api:
	go run ./cmd/api
run-worker:
	go run ./cmd/worker
vet:
	go vet ./...
lint:
	golangci-lint run
fmt:
	gofmt -s -w .
tidy:
	go mod tidy
