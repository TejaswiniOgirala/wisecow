# Wisecow – Kubernetes Deployment with CI/CD and TLS

## Project Overview

This project containerizes the Wisecow application and prepares it for deployment on Kubernetes.

It includes:
- Dockerfile for container image creation.
- Kubernetes Deployment and Service manifests.
- Kubernetes Ingress configuration with HTTPS/TLS.
- GitHub Actions workflow for automated Docker image builds and publishing to GitHub Container Registry (GHCR).

## Architecture

1. Wisecow runs inside a Docker container.
2. Kubernetes Deployment manages the application pod.
3. Kubernetes Service exposes the application internally.
4. Traefik Ingress routes external HTTPS traffic to the Service.
5. GitHub Actions builds and publishes updated images to GHCR when changes are pushed to the main branch.

## Project Structure

```text
wisecow/
├── .github/
│   └── workflows/
│       └── docker-build.yml
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
├── .dockerignore
├── .gitattributes
├── .gitignore
├── Dockerfile
├── README.md
└── wisecow.sh
```

## Docker Image

The Dockerfile uses Ubuntu 24.04 and installs the application dependencies:
- Bash
- Fortune
- Cowsay
- Netcat OpenBSD

The application runs as a non-root user.

## CI/CD Pipeline

GitHub Actions automatically:
1. Checks out the repository.
2. Sets up Docker Buildx.
3. Authenticates with GHCR using GitHub's GITHUB_TOKEN.
4. Builds the Docker image.
5. Publishes the `latest` and commit-specific image tags.

The workflow is located at `.github/workflows/docker-build.yml`.

## Kubernetes Deployment

Kubernetes manifests are located in the `k8s/` directory.

- `deployment.yaml`: Defines the application Pod and security settings.
- `service.yaml`: Exposes the application internally using ClusterIP.
- `ingress.yaml`: Configures HTTP routing and TLS termination through Traefik.

## HTTPS / TLS

The Ingress configuration uses:
- Hostname: `wisecow.local`
- Ingress class: `traefik`
- TLS Secret: `wisecow-tls`

A TLS certificate must be provisioned in the Kubernetes cluster before HTTPS access is available.

For local testing, a self-signed certificate may be used. For production, use a trusted certificate authority.

## Deployment Prerequisites

- Docker
- Kubernetes cluster
- kubectl
- Traefik Ingress Controller
- A GHCR image accessible to the Kubernetes cluster

## Security

- Container runs as a non-root user.
- Privilege escalation is disabled.
- Linux capabilities are dropped.
- Kubernetes seccomp RuntimeDefault profile is enabled.
- TLS private keys and certificates are excluded from Git using `.gitignore`.

## Project Status

The application has been successfully containerised, deployed, and tested on a local Kubernetes cluster.

Completed:
- Docker image built and published to GitHub Container Registry (GHCR).
- GitHub Actions CI/CD workflow successfully builds and publishes images on pushes to the main branch.
- Wisecow deployed successfully using a Kubernetes Deployment.
- Kubernetes ClusterIP Service configured on port 4499.
- Traefik Ingress configured for wisecow.local.
- Self-signed TLS certificate issued using cert-manager.
- HTTPS connectivity verified successfully with HTTP 200 OK.
- Application response verified, including the ASCII cow and fortune output.

Deployment validation:
- Kubernetes pod: 1/1 Running.
- TLS certificate: Ready.
- HTTPS endpoint: Successfully tested through local port forwarding.

Note: This is a local Kubernetes deployment using a self-signed certificate. The certificate is not publicly trusted.