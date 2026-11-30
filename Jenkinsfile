pipeline {
  agent any
  environment {
    IMAGE = "saidessoubai/cicd-estk"
    TAG = "${env.BUILD_NUMBER}"
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build') {
      steps { bat 'pip install -r app/requirements.txt && pip install pytest' }
    }
    stage('Tests') {
      steps { bat 'python -m pytest tests/ -v' }
    }
    stage('Scan') {
      steps { echo 'Trivy scan (a activer en TP)' }
    }
    stage('Docker Build') {
      steps { bat 'docker build -t %IMAGE%:%TAG% -t %IMAGE%:latest .' }
    }
    stage('Docker Push') {
      steps {
        withCredentials([usernamePassword(credentialsId: "docker-hub", usernameVariable: "U", passwordVariable: "P")]) {
          bat 'docker login -u %U% -p %P% && docker push %IMAGE%:%TAG% && docker push %IMAGE%:latest'
        }
      }
    }
    stage('Deploy K8s') {
    steps {
        bat '''
            set KUBECONFIG=C:\\ProgramData\\Jenkins\\.jenkins\\.kube\\config
            kubectl --validate=false apply -f k8s/
            kubectl rollout status deployment/cicd-estk-app
        '''
    }
}
    }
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