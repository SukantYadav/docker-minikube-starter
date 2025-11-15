# Flask + Docker + Minikube Starter

A minimal example to build a Docker image and run it on Minikube using Kubernetes manifests.

## Prereqs
- Docker
- Minikube
- kubectl
- (Optional) Make

## 1) Start Minikube
```bash
minikube start
```

## 2) Build image inside Minikube's Docker
```bash
eval $(minikube docker-env)
docker build -t flask-demo:local .
```
Or with Make:
```bash
make build
```

Verify:
```bash
docker images | grep flask-demo
```

## 3) Deploy to Kubernetes
```bash
kubectl apply -f k8s/deployment.yaml -f k8s/service.yaml
kubectl get pods -w
```

## 4) Access the service
**Option A:** Port-forward
```bash
kubectl port-forward svc/flask-demo-svc 8080:80
# Open http://localhost:8080/
```

**Option B:** Minikube service helper
```bash
minikube service flask-demo-svc --url
```

**Option C (Optional):** Ingress
```bash
minikube addons enable ingress
kubectl apply -f k8s/ingress.yaml
# Add to /etc/hosts: 127.0.0.1 flask.local
# Then run: minikube tunnel
# Open http://flask.local/
```

## 5) Update & Redeploy
```bash
eval $(minikube docker-env)
docker build -t flask-demo:local .
kubectl rollout restart deployment/flask-demo
kubectl get pods
```

## 6) Cleanup
```bash
kubectl delete -f k8s/deployment.yaml -f k8s/service.yaml
```

### Troubleshooting
- Ensure you're using Minikube's Docker daemon before building:
  `eval $(minikube docker-env)`
- To switch back: `eval $(minikube docker-env -u)`
- If image not found: confirm the tag is `flask-demo:local` and the Deployment uses the same tag.
