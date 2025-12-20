# 🚀 Shishant Kanojia's Jenkins CI/CD Project

[![CNCF Landscape](https://img.shields.io/badge/CNCF-Landscape-blue)](https://landscape.cncf.io/)
[![BuildPacks](https://img.shields.io/badge/Cloud%20Native-BuildPacks-green)](https://buildpacks.io/)
[![Jenkins](https://img.shields.io/badge/Jenkins-CI%2FCD-red)](https://jenkins.io/)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-blue)](https://kubernetes.io/)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-purple)](https://terraform.io/)

> **Hello Dosto!** Welcome to a cloud-native CI/CD pipeline built with CNCF tools and modern DevOps practices.

## 🌟 Overview

A production-ready Jenkins CI/CD pipeline leveraging **CNCF (Cloud Native Computing Foundation)** tools and **Cloud Native BuildPacks** for modern application deployment.

### 🏗️ CNCF Tools Integration
- **🐳 Containerd** - Container runtime
- **☸️ Kubernetes** - Container orchestration
- **🔧 Helm** - Package management
- **📊 Prometheus** - Monitoring
- **🔍 Jaeger** - Distributed tracing
- **🌐 Envoy** - Service mesh
- **🗄️ etcd** - Key-value store

### 📦 Cloud Native BuildPacks
- **Automatic language detection**
- **Optimized container images**
- **Security best practices**
- **Multi-language support**
- **Reproducible builds**

## 📁 Project Structure

```
jenkins-ci-cd-project/
├── 📄 Jenkinsfile                  # Declarative pipeline
├── 📖 README.md                    # This file
├── 🏗️ infra/                       # Infrastructure as Code
│   ├── terraform/                  # AWS resources
│   └── ansible/                    # Configuration management
├── 🔧 scripts/                     # Automation scripts
│   ├── build.sh                    # BuildPacks integration
│   ├── test.sh                     # Testing automation
│   ├── deploy.sh                   # Kubernetes deployment
│   └── cleanup.sh                  # Resource cleanup
├── 🐍 app/                         # Flask application
│   ├── src/app.py                  # Main application
│   ├── tests/                      # Unit tests
│   ├── requirements.txt            # Dependencies
│   └── Dockerfile                  # Container config
├── 🔍 ci/                          # CI configurations
│   ├── sonar-project.properties    # Code quality
│   └── buildpacks.yml              # BuildPacks config
├── ☸️ k8s/                         # Kubernetes manifests
│   ├── deployment.yaml             # App deployment
│   ├── service.yaml                # Load balancer
│   └── ingress.yaml                # External access
└── 🔄 .github/workflows/           # GitHub Actions
```

## 🚀 Quick Start

### Prerequisites
```bash
# Install required tools
curl -sSL https://get.docker.com/ | sh
curl -LO https://storage.googleapis.com/kubernetes-release/release/$(curl -s https://storage.googleapis.com/kubernetes-release/release/stable.txt)/bin/linux/amd64/kubectl
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
```

## 📦 CNCF BuildPacks Installation & Usage

### 🐧 Linux Installation

#### Method 1: Direct Download (Recommended)
```bash
# Download and install Pack CLI
wget https://github.com/buildpacks/pack/releases/download/v0.32.1/pack-v0.32.1-linux.tgz
tar xvf pack-v0.32.1-linux.tgz
sudo mv pack /usr/local/bin/
pack --version
```

#### Method 2: Using Package Managers

**Ubuntu/Debian:**
```bash
# Add BuildPacks repository
curl -sSL "https://github.com/buildpacks/pack/releases/download/v0.32.1/pack-v0.32.1-linux.tgz" | sudo tar -C /usr/local/bin/ --no-same-owner -xzv pack

# Verify installation
pack --version
pack config trusted-builders add gcr.io/buildpacks/builder:v1
```

**CentOS/RHEL/Fedora:**
```bash
# Download and install
sudo wget -O /usr/local/bin/pack https://github.com/buildpacks/pack/releases/download/v0.32.1/pack-v0.32.1-linux
sudo chmod +x /usr/local/bin/pack
pack --version
```

### 🔧 BuildPacks Configuration

#### 1. Set Default Builder
```bash
# Set Google Cloud BuildPacks as default
pack config default-builder gcr.io/buildpacks/builder:v1

# Or use Paketo BuildPacks
pack config default-builder paketobuildpacks/builder:base

# List available builders
pack builder suggest
```

#### 2. Trust Builders
```bash
# Trust commonly used builders
pack config trusted-builders add gcr.io/buildpacks/builder:v1
pack config trusted-builders add paketobuildpacks/builder:base
pack config trusted-builders add heroku/buildpacks:20
```

### 🏗️ Using BuildPacks in Your Project

#### Basic Usage
```bash
# Navigate to your project
cd jenkins-ci-cd-project/app

# Build with auto-detection
pack build shishant-app

# Build with specific builder
pack build shishant-app --builder gcr.io/buildpacks/builder:v1

# Build with environment variables
pack build shishant-app \
  --builder gcr.io/buildpacks/builder:v1 \
  --env BP_PYTHON_VERSION=3.9 \
  --env BP_WEB_SERVER=gunicorn
```

#### Advanced Configuration
```bash
# Build with project descriptor
pack build shishant-app --descriptor ../ci/buildpacks.yml

# Build with custom buildpacks
pack build shishant-app \
  --buildpack paketo-buildpacks/python \
  --buildpack paketo-buildpacks/pip

# Build with volume mounts
pack build shishant-app \
  --volume /host/path:/container/path
```

### 🐳 Running Your BuildPacks Image

```bash
# Run the built image
docker run -p 8080:8080 shishant-app

# Run with environment variables
docker run -p 8080:8080 \
  -e PORT=8080 \
  -e FLASK_ENV=production \
  shishant-app

# Run in background
docker run -d -p 8080:8080 --name my-app shishant-app
```

### 🔍 Inspecting BuildPacks Images

```bash
# Inspect image details
pack inspect shishant-app

# View image layers
pack inspect shishant-app --bom

# Check buildpacks used
docker inspect shishant-app | grep -i buildpack
```

### 🚀 Project Integration

#### 1. Create project.toml
```toml
# project.toml
[project]
id = "shishant-kanojia-app"
name = "Shishant's Flask App"
version = "1.0.0"

[build]
include = [
  "src/",
  "requirements.txt"
]
exclude = [
  "tests/",
  "*.pyc",
  "__pycache__/"
]

[[build.buildpacks]]
id = "paketo-buildpacks/python"
version = "1.0.0"

[[build.env]]
name = "BP_PYTHON_VERSION"
value = "3.9.*"

[[build.env]]
name = "BP_WEB_SERVER"
value = "gunicorn"
```

#### 2. Update Build Script
```bash
# scripts/build.sh
#!/bin/bash
set -e

echo "🚀 Building with CNCF BuildPacks..."

# Build with project descriptor
pack build shishant-app:${BUILD_NUMBER:-latest} \
  --descriptor project.toml \
  --builder gcr.io/buildpacks/builder:v1 \
  --publish

echo "✅ BuildPacks build completed!"
```

### 🌐 Access Your Application

#### Local Development
```bash
# Build and run locally
pack build shishant-app
docker run -p 8080:8080 shishant-app

# Access the application
open http://localhost:8080
# or
curl http://localhost:8080
```

#### Production URLs
- **Main Site**: `http://localhost:8080`
- **API Endpoint**: `http://localhost:8080/api`
- **Health Check**: `http://localhost:8080/health`

### 🔧 Troubleshooting BuildPacks

```bash
# Check pack version
pack --version

# List trusted builders
pack config trusted-builders list

# Clear pack cache
pack config prune

# Verbose build output
pack build shishant-app --verbose

# Check Docker daemon
docker info
sudo systemctl status docker
```

### 📊 BuildPacks vs Traditional Docker

| Feature | BuildPacks | Traditional Docker |
|---------|------------|--------------------|
| **Setup** | Zero config | Manual Dockerfile |
| **Security** | Auto-patching | Manual updates |
| **Size** | Optimized layers | Often bloated |
| **Speed** | Layer caching | Full rebuilds |
| **Maintenance** | Automatic | Manual effort |

### 🎯 Best Practices

1. **Use project.toml** for consistent builds
2. **Pin buildpack versions** for reproducibility
3. **Set environment variables** for configuration
4. **Use .packignore** to exclude unnecessary files
5. **Trust only verified builders** for security
6. **Cache dependencies** for faster builds
7. **Monitor image sizes** and optimize regularly

### 🔧 Setup

1. **Clone Repository**
```bash
git clone <your-repo-url>
cd jenkins-ci-cd-project
```

2. **Install BuildPacks (Linux)**
```bash
# Install Pack CLI
wget https://github.com/buildpacks/pack/releases/download/v0.32.1/pack-v0.32.1-linux.tgz
tar xvf pack-v0.32.1-linux.tgz
sudo mv pack /usr/local/bin/
pack config default-builder gcr.io/buildpacks/builder:v1
```

3. **Build & Run Application**
```bash
# Build with BuildPacks
cd app
pack build shishant-app --builder gcr.io/buildpacks/builder:v1

# Run the application
docker run -p 8080:8080 shishant-app

# Access website
open http://localhost:8080
```

4. **Infrastructure Deployment**
```bash
cd infra/terraform
terraform init
terraform plan
terraform apply
```

5. **Jenkins Configuration**
```bash
# Install Jenkins plugins
- Pipeline
- Kubernetes
- Docker Pipeline
- BuildPacks Plugin
```

## 🔄 CI/CD Pipeline

### Pipeline Stages

| Stage | Tool | Description |
|-------|------|-------------|
| 🔍 **Checkout** | Git | Source code retrieval |
| 🏗️ **Build** | BuildPacks | Cloud-native image creation |
| 🧪 **Test** | pytest | Unit & integration tests |
| 📊 **Quality** | SonarQube | Code quality analysis |
| 🚀 **Deploy** | Kubernetes | Production deployment |
| 📧 **Notify** | Email | Build status notifications |

### CNCF Integration Flow

```mermaid
graph TD
    A[Git Push] --> B[Jenkins Pipeline]
    B --> C[BuildPacks Build]
    C --> D[Container Registry]
    D --> E[Kubernetes Deploy]
    E --> F[Prometheus Monitor]
    F --> G[Jaeger Trace]
```

## 🛠️ BuildPacks Configuration

### Supported Languages
- 🐍 **Python** (Flask/Django)
- ☕ **Java** (Spring Boot)
- 🟢 **Node.js** (Express)
- 🔷 **Go** (Gin/Echo)
- 💎 **Ruby** (Rails)

### BuildPacks Commands
```bash
# Build application
pack build my-app --builder gcr.io/buildpacks/builder:v1

# Run locally
docker run -p 8080:8080 my-app

# Inspect image
pack inspect my-app
```

## ☸️ Kubernetes Deployment

### CNCF Tools Stack
```yaml
# Monitoring Stack
Prometheus + Grafana
Jaeger Tracing
Fluentd Logging

# Service Mesh
Istio/Linkerd
Envoy Proxy

# Security
Falco Runtime Security
OPA Policy Engine
```

### Deploy Commands
```bash
# Apply manifests
kubectl apply -f k8s/

# Check deployment
kubectl get pods -l app=my-app

# Access application
kubectl port-forward svc/my-app-service 8080:80
```

## 📊 Monitoring & Observability

### Prometheus Metrics
- Application performance
- Resource utilization
- Custom business metrics

### Jaeger Tracing
- Request flow tracking
- Performance bottlenecks
- Service dependencies

## 🔒 Security

### CNCF Security Tools
- **Falco** - Runtime security monitoring
- **OPA** - Policy as code
- **Notary** - Image signing
- **TUF** - Secure software updates

## 🌐 Access Points

- **Application**: `http://shishant-kanojia.example.com`
- **API Endpoint**: `http://shishant-kanojia.example.com/api`
- **Health Check**: `http://shishant-kanojia.example.com/health`
- **Metrics**: `http://shishant-kanojia.example.com/metrics`

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open Pull Request

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Shishant Kanojia**
- 📧 Email: shishantkanojia90@gmail.com
- 🐙 GitHub: [@shishant-kanojia](https://github.com/shishant-kanojia)
- 💼 LinkedIn: [Shishant Kanojia](https://linkedin.com/in/shishant-kanojia)

---

<div align="center">

**🎉 Hello Dosto! Welcome to Cloud Native DevOps! 🎉**

*Built with ❤️ using CNCF tools and modern DevOps practices*

</div>
