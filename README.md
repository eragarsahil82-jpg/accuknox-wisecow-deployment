# WiseCow – Docker & Kubernetes Deployment

## Project Overview
WiseCow is a simple web application that displays random fortunes with ASCII cow art. This project demonstrates containerization, Kubernetes deployment, CI/CD automation, and secure HTTPS communication.

## Technology Stack
- **Application:** Bash, Fortune, Cowsay
- **Containerization:** Docker
- **Orchestration:** Kubernetes (Minikube)
- **Service Exposure:** Kubernetes NodePort
- **Ingress & TLS:** NGINX Ingress Controller, OpenSSL
- **CI/CD:** GitHub Actions
- **Image Registry:** Docker Hub

## Implementation
1. **Docker:** Created a Dockerfile to install dependencies and containerize the WiseCow application.
2. **Docker Hub:** Built and published the image as `enmaa/wisecow:latest`.
3. **Kubernetes:** Deployed the application with two replicas, resource limits, and health probes.
4. **Service:** Exposed the application using a NodePort service.
5. **TLS:** Configured NGINX Ingress with a TLS certificate to enable HTTPS access.
6. **CI/CD:** Configured GitHub Actions to automatically build and push Docker images whenever changes are pushed to the `main` branch.

## Verification
The deployment was tested successfully. Both Kubernetes pods are running, the service is accessible, and HTTPS requests return `HTTP 200 OK`.

**Note:** The project uses a self-signed TLS certificate for local testing.

## Screenshots

### 1. Docker Image and Running Container
![Docker Container](screenshots/01-docker-container.png)

### 2. Docker Hub Image
![Docker Hub](screenshots/02-dockerhub-image.png)

### 3. GitHub Actions CI/CD
![GitHub Actions](screenshots/03-github-actions-success.png)

### 4. Kubernetes Deployment, Service and TLS
![Kubernetes](screenshots/04-kubernetes-deployment-service-tls.png)

### 5. HTTPS Verification
![HTTPS](screenshots/05-https-verification.png)

### 6. WiseCow Application
![WiseCow Browser](screenshots/06-wisecow-browser.png)