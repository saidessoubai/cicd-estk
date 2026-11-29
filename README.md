# TP - Pipeline CI/CD Jenkins / Docker / Kubernetes - ESTK
Auteurs: ESSOUBAI Said & HAMDADA Youness - 2026/2027 - Cybersecurite, Cloud et IA
## Lancer en local
pip install -r app/requirements.txt
python -m app.app
# Tester: http://localhost:5000/ et /health
## Docker
docker build -t cicd-estk:1.0 .
docker run -p 5000:5000 cicd-estk:1.0
## Kubernetes (minikube / kind)
kubectl apply -f k8s/
kubectl get pods,svc,deployments
minikube service cicd-estk-service
## Jenkins
Creer un job Pipeline, brancher GitHub (webhook), ajouter credential docker-hub, lancer Build Now.
