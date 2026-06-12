# gola

`gola` is a Go port of the HOLA (Human-like Orthogonal Layout Algorithm)
engine from Adaptagrams / libdialect.

It provides a standalone orthogonal layout engine for rectangular graphs:
tree peeling, constrained stress minimisation, orthogonal hub/link routing,
and deterministic overlap repair.

## Package

```go
import "github.com/andrewh/gola/pkg/hola"
```

## Attribution

This port is based on the Adaptagrams `cola` / `libdialect` codebase,
maintained by Michael Wybrow and contributors.

Adaptagrams is licensed under LGPL-2.1-or-later; see `LICENSE`.
