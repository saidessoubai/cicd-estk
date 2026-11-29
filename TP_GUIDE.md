# TP PRATIQUE - 60 a 90 min
## Objectifs
1. Conteneuriser une app Flask 2. Tester 3. Pipeline Jenkins 4. Deployer sur K8s 5. Verifier + Rollback
## Etape 0 - Verifications
docker --version; kubectl version; jenkins (localhost:8080); minikube status
## Etape 1 - Local
python -m pytest tests/ -v ; python -m app.app ; curl localhost:5000/health
## Etape 2 - Docker
docker build -t cicd-estk:1.0 . ; docker run -p 5000:5000 cicd-estk:1.0 ; docker images
## Etape 3 - Jenkins
Creer Pipeline > SCM Git > Jenkinsfile > Ajouter credential docker-hub > Build Now > Lire la console par stage
## Etape 4 - Kubernetes
kubectl apply -f k8s/ ; kubectl get pods -w ; kubectl rollout status deployment/cicd-estk-app ; curl NodePort
## Etape 5 - Changement + Rollback
Modifier message dans app.py -> git push -> Jenkins relance -> Verifier nouvelle version
Rollback: kubectl rollout undo deployment/cicd-estk-app ; kubectl rollout history deployment/cicd-estk-app
## Questions du prof (anticipees)
- Pourquoi multi-stage ? Image plus petite, moins de failles.
- Pourquoi 2 replicas ? Haute dispo, rolling update sans coupure.
- Que se passe-t-il si un test echoue ? Pipeline stoppee, rien ne part en prod.
- Ou sont les secrets ? Jenkins Credentials / K8s Secrets, jamais dans Git.
