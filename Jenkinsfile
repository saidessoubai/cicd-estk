pipeline {
  agent any
  environment {
    IMAGE = "saidessb/cicd-estk"
    TAG = "${env.BUILD_NUMBER}"
  }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Build') { steps { sh 'pip install -r app/requirements.txt' } }
    stage('Tests') { steps { sh 'python -m pytest tests/ -v' } }
    stage('Scan') { steps { echo 'Trivy scan (a activer en TP)' } }
    stage('Docker Build') { steps { sh 'docker build -t $IMAGE:$TAG -t $IMAGE:latest .' } }
    stage('Docker Push') { steps { withCredentials([usernamePassword(credentialsId: "docker-hub", usernameVariable: "U", passwordVariable: "P")]) { sh 'echo $P | docker login -u $U --password-stdin && docker push $IMAGE:$TAG && docker push $IMAGE:latest' } } }
    stage('Deploy K8s') { steps { sh 'kubectl apply -f k8s/ && kubectl rollout status deployment/cicd-estk-app' } }
  }
    post {
    always {
      echo 'Pipeline terminee'
    }
    success {
      echo 'Deploiement reussi'
    }
    failure {
      echo 'Echec - verifier les logs'
    }
  }
}
