# Docker Hello World Web

A minimal Docker image that serves a basic "Hello, World!" web page.

## What it does

The image is based on `python:3.15-alpine` and runs Python's built-in HTTP
server (`python3 -m http.server`) on port `8080`, serving the static
`index.html` page included in this repository.

## Files

- `Dockerfile` — builds the image and starts the HTTP server
- `index.html` — the static page served by the container

## Build

```sh
docker build -t hello-world-web .
```

## Run

```sh
docker run -p 8080:8080 hello-world-web
```

Then open http://localhost:8080 in your browser.

## Docker Hub

The image is published on Docker Hub:
[fabienlavocat/hello-world-web](https://hub.docker.com/r/fabienlavocat/hello-world-web)

```sh
docker pull fabienlavocat/hello-world-web
docker run -p 8080:8080 fabienlavocat/hello-world-web
```

## Platforms

The image is multi-platform — Docker automatically pulls the right variant:

- `linux/amd64`
- `linux/arm64`
