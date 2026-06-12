.PHONY: build test lint clean

build: test

test:
	go test ./...

lint:
	@test -z "$$(gofmt -s -l .)" || (gofmt -s -l . && exit 1)
	go vet ./...

clean:
	rm -rf build/
