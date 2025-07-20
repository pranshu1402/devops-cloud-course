# E-Commerce Store - Kubernetes Deployment

Ye complete Kubernetes setup hai aapke E-Commerce Store ke liye! 🚀

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │  API Gateway    │    │   MongoDB       │
│   (React)       │    │   (Nginx)       │    │   Database      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         └───────────────────────┼───────────────────────┘
                                 │
         ┌─────────────────────────────────────────────────┐
         │                                                 │
    ┌────▼────┐    ┌────▼────┐    ┌────▼────┐    ┌────▼────┐
    │  User   │    │ Product │    │  Cart   │    │  Order  │
    │ Service │    │ Service │    │ Service │    │ Service │
    └─────────┘    └─────────┘    └─────────┘    └─────────┘
```

## 📁 Files Structure

```
k8s/
├── namespace.yaml           # E-commerce namespace
├── configmap.yaml          # Environment variables
├── mongodb-deployment.yaml # MongoDB database
├── user-service.yaml       # User authentication service
├── product-service.yaml    # Product management service
├── cart-service.yaml       # Shopping cart service
├── order-service.yaml      # Order management service
├── api-gateway.yaml        # Nginx API Gateway
├── frontend.yaml           # React frontend
├── ingress.yaml            # Ingress for external access
├── deploy.sh              # Deployment script
└── README.md              # This file
```

## 🚀 Quick Start

### Prerequisites

1. **Kubernetes Cluster** (Minikube, Docker Desktop, or cloud cluster)
2. **kubectl** installed and configured
3. **Docker images** already built and pushed to Docker Hub

### Step 1: Build and Push Docker Images

```bash
# Make sure you're in the project root
chmod +x docker_hub.sh
./docker_hub.sh
```

### Step 2: Deploy to Kubernetes

```bash
# Navigate to k8s directory
cd k8s

# Make deploy script executable
chmod +x deploy.sh

# Run deployment
./deploy.sh
```

### Step 3: Access Your Application

```bash
# Check if all pods are running
kubectl get pods -n ecommerce-store

# Get service URLs
kubectl get svc -n ecommerce-store

# Port forward for local access (if using Minikube)
kubectl port-forward svc/frontend-service 3000:3000 -n ecommerce-store
kubectl port-forward svc/api-gateway-service 8080:80 -n ecommerce-store
```

## 🔧 Configuration

### Environment Variables

Edit `configmap.yaml` to change:
- Database connection string
- JWT secret
- Node environment
- Port configurations

### Scaling

Har service ko individually scale kar sakte hain:

```bash
# Scale user service to 3 replicas
kubectl scale deployment user-service --replicas=3 -n ecommerce-store

# Scale frontend to 5 replicas
kubectl scale deployment frontend --replicas=5 -n ecommerce-store
```

### Resource Limits

Har service mein resource limits set hain:
- **Memory**: 128Mi request, 256Mi limit
- **CPU**: 100m request, 200m limit

## 📊 Monitoring

### Check Pod Status
```bash
kubectl get pods -n ecommerce-store
```

### View Logs
```bash
# User service logs
kubectl logs -f deployment/user-service -n ecommerce-store

# Frontend logs
kubectl logs -f deployment/frontend -n ecommerce-store

# MongoDB logs
kubectl logs -f deployment/mongodb -n ecommerce-store
```

### Check Services
```bash
kubectl get svc -n ecommerce-store
```

## 🛠️ Troubleshooting

### Common Issues

1. **Pods not starting**: Check if Docker images exist
   ```bash
   kubectl describe pod <pod-name> -n ecommerce-store
   ```

2. **Database connection issues**: Check MongoDB pod status
   ```bash
   kubectl get pods -l app=mongodb -n ecommerce-store
   ```

3. **Service communication issues**: Check service endpoints
   ```bash
   kubectl get endpoints -n ecommerce-store
   ```

### Cleanup

```bash
# Delete entire namespace (removes everything)
kubectl delete namespace ecommerce-store

# Or delete individual resources
kubectl delete -f . -n ecommerce-store
```

## 🔒 Security Notes

1. **JWT Secret**: Production mein strong secret use karein
2. **Database**: MongoDB ko external database se connect karein
3. **Ingress**: SSL/TLS certificates add karein
4. **Network Policies**: Service-to-service communication restrict karein

## 📈 Production Recommendations

1. **Use Helm Charts** for better management
2. **Add Horizontal Pod Autoscaler (HPA)**
3. **Implement proper logging** (ELK stack)
4. **Add monitoring** (Prometheus + Grafana)
5. **Use external database** (MongoDB Atlas, AWS DocumentDB)
6. **Implement proper backup strategies**

## 🎯 Benefits of This Setup

✅ **Scalability**: Har service independently scale ho sakta hai
✅ **High Availability**: Multiple replicas with health checks
✅ **Load Balancing**: Kubernetes automatically load balance karta hai
✅ **Easy Updates**: Rolling updates without downtime
✅ **Resource Management**: CPU and memory limits
✅ **Service Discovery**: Automatic service discovery
✅ **Health Monitoring**: Liveness and readiness probes

Ye setup production-ready hai aur easily scale kar sakta hai! 🚀 