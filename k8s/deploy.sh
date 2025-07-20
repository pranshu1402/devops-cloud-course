#!/bin/bash

echo "🚀 Deploying E-Commerce Store to Kubernetes..."

# Create namespace
echo "📦 Creating namespace..."
kubectl apply -f namespace.yaml

# Apply ConfigMap
echo "⚙️  Applying ConfigMap..."
kubectl apply -f configmap.yaml

# Deploy MongoDB
echo "🗄️  Deploying MongoDB..."
kubectl apply -f mongodb-deployment.yaml

# Wait for MongoDB to be ready
echo "⏳ Waiting for MongoDB to be ready..."
kubectl wait --for=condition=ready pod -l app=mongodb -n ecommerce-store --timeout=60s

# Deploy microservices
echo "🔧 Deploying microservices..."
kubectl apply -f user-service.yaml
kubectl apply -f product-service.yaml
kubectl apply -f cart-service.yaml
kubectl apply -f order-service.yaml

# Deploy API Gateway
echo "🌐 Deploying API Gateway..."
kubectl apply -f api-gateway.yaml

# Deploy Frontend
echo "🎨 Deploying Frontend..."
kubectl apply -f frontend.yaml

# Deploy Ingress
echo "🚪 Deploying Ingress..."
kubectl apply -f ingress.yaml

# Wait for all pods to be ready
echo "⏳ Waiting for all pods to be ready..."
kubectl wait --for=condition=ready pod -l app=user-service -n ecommerce-store --timeout=300s
kubectl wait --for=condition=ready pod -l app=product-service -n ecommerce-store --timeout=300s
kubectl wait --for=condition=ready pod -l app=cart-service -n ecommerce-store --timeout=300s
kubectl wait --for=condition=ready pod -l app=order-service -n ecommerce-store --timeout=300s
kubectl wait --for=condition=ready pod -l app=api-gateway -n ecommerce-store --timeout=300s
kubectl wait --for=condition=ready pod -l app=frontend -n ecommerce-store --timeout=300s

echo "✅ Deployment completed successfully!"
echo ""
echo "📊 Check deployment status:"
kubectl get pods -n ecommerce-store
echo ""
echo "🌐 Access your application:"
echo "Frontend: http://ecommerce.local"
echo "API: http://ecommerce.local/api"
echo ""
echo "🔍 To check logs:"
echo "kubectl logs -f deployment/user-service -n ecommerce-store"
echo "kubectl logs -f deployment/frontend -n ecommerce-store" 