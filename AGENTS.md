# AGENTS.md - gola

Go port of the HOLA orthogonal layout engine from Adaptagrams. This file
follows the [agents.md](https://agents.md) convention and provides guidance
for AI coding agents working in this repository.

## Project Overview

- **Module**: `github.com/andrewh/gola`
- **Language**: Go 1.25+, modern constructs (`any`, `context.Context`)
- **Package**: `pkg/hola/` (standalone layout engine)

## Quick Commands

- **Build**: `go test ./...`
- **Test**: `go test ./...`
- **Lint**: `gofmt -s -w . && go vet ./...`

## Repository Structure

```
pkg/hola/      # HOLA orthogonal layout engine
```

## Key Concepts

- **Graph**: Rectangular nodes plus undirected edges, laid out in place by `DoHOLA`
- **Layout engine**: `pkg/hola` is the public package; keep repo-specific logic out of it

## Code Quality

- Wrap errors with `%w`; use sentinel errors
- Use constants for often-used string values to prevent typos
- No magic numbers; use named constants or variables
- No descriptive single-line comments
- Professional, concise tone; no emojis
- Always ensure tests pass before committing
- Preserve Adaptagrams attribution in licensing and docs

## Commits and Releases

- Single task per commit, no AI attribution in commit messages
- Tag and release only for user-visible features or bug fixes

## Property Testing and Fuzzing

- Property tests use `pgregory.net/rapid`
- Fuzz targets wrap property tests via `rapid.MakeFuzz` and live in `fuzz_test.go` files alongside property tests
- Fuzz corpus is stored in `testdata/fuzz/` directories and replays automatically during `go test ./...`
- To run fuzz targets for extended periods: `go test ./pkg/hola/ -fuzz=FuzzName -fuzztime=5m`
- After fuzzing, copy new corpus entries from the Go build fuzz cache (`~/Library/Caches/go-build/fuzz/` on macOS) to `testdata/fuzz/` and commit
