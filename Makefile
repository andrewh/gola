.PHONY: build test lint site clean

build: test

test:
	go test ./...

lint:
	@test -z "$$(gofmt -s -l .)" || (gofmt -s -l . && exit 1)
	go vet ./...

site:
	mkdocs build --strict

clean:
	rm -rf build/
