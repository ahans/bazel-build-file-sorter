.PHONY: build test lint vet format clean all

VERSION := $(shell git describe --tags --always --dirty)

all: format tidy build test vet lint

format:
	gofmt -w .

tidy:
	go mod tidy

build:
	go build -ldflags "-X main.version=$(VERSION)" ./...

test:
	go test ./...

vet:
	go vet ./...

lint:
	golangci-lint run ./...

clean:
	rm -f bazel-build-file-sorter*
