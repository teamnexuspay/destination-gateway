.PHONY: build test vet run

build:
	mkdir -p build
	go build -trimpath -o build/destination-gateway ./cmd/destination-gateway

test:
	go test ./...

vet:
	go vet ./...

run:
	./scripts/buildAndRun.sh --profile local
