APP_NAME := flask-demo
        IMAGE := $(APP_NAME):local

        use-minikube:
		eval $$(minikube docker-env)

        build:
		eval $$(minikube docker-env); docker build -t $(IMAGE) .

        apply:
		kubectl apply -f k8s/deployment.yaml -f k8s/service.yaml

        status:
		kubectl get pods,svc -l app=$(APP_NAME)

        logs:
		kubectl logs -l app=$(APP_NAME) --tail=100 --all-containers=true

        port-forward:
		kubectl port-forward svc/$(APP_NAME)-svc 8080:80

        delete:
		kubectl delete -f k8s/deployment.yaml -f k8s/service.yaml || true

        enable-ingress:
		minikube addons enable ingress

        apply-ingress:
		kubectl apply -f k8s/ingress.yaml

        tunnel:
		minikube tunnel
