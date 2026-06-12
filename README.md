# Zig Zap Corpus App

Minimal Zap web server for the devcontainer setup evaluation corpus.

## Setup

```bash
zig build --fetch
```

## Run

```bash
zig build run
```

The server listens on `0.0.0.0:${PORT:-3000}`.

## Endpoints

- `GET /`
- `GET /healthz`
