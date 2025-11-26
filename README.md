# DevSpace Golang Quickstart

## Overview
Simple Go HTTP server deployed to local Kubernetes cluster using DevSpace. Demonstrates hot-reload development workflow with Go in Kubernetes.

## What's Inside
- Basic Go HTTP server with HTML response
- DevSpace configuration for local development
- Multi-stage Dockerfile (development + production)
- Hot-reload on file changes using `go run`
- Port forwarding and SSH access

## Prerequisites
- Docker
- kubectl
- DevSpace CLI
- KIND cluster running (`cvl-local`)

## Quick Start

### Using the helper script (Recommended)
```bash
./start.sh
```

### Manual setup
```bash
# Set kubeconfig to use kind cluster
export KUBECONFIG=~/.kube/config-kind-local

# Start development
devspace dev
```

## Access
- Application: http://localhost:8080
- Debug port: localhost:2345 (for Delve debugger)

## Development Workflow
1. Run `./start.sh` to start dev mode
2. Edit `main.go`
3. Changes sync automatically and container restarts with `go run main.go`
4. Refresh browser to see changes

## Features
- **Hot reload**: File changes trigger automatic container restart
- **SSH access**: Connect your IDE to the remote dev environment
- **Port forwarding**: Access app and debugger from localhost
- **File sync**: Bidirectional sync between local and container

## Notes
- Uses separate kubeconfig (`~/.kube/config-kind-local`) to avoid conflicts with cloud clusters
- DevSpace uses `ghcr.io/loft-sh/devspace-containers/go:1.18-alpine` as dev image
- Production image uses distroless base for minimal attack surface
- If devspace caches wrong context, run: `rm -rf .devspace/`
