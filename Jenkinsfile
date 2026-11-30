// Pipeline CI/CD - ESTK Kenitra
// ESSOUBAI Said + HAMDADA Youness
// Jenkins + Docker + Kubernetes

pipeline {
    // agent any = khdem f ay machine Jenkins kay-l9a
    agent any

    // Variables globales - kay-t-sta3mlo f ga3 les stages
    environment {
        // Smiya dyal l'image f Docker Hub - dyalek nta
        IMAGE = "saidessoubai/cicd-estk"

        // Fin kayn config dyal Kubernetes bach Jenkins y-l9a Minikube
        // 7it Jenkins khdam b SYSTEM, ma kay-l9ahch bo7do
        KUBECONFIG = "C:\\ProgramData\\Jenkins\\.jenkins\\.kube\\config"
    }

    // Hna kay-bdaw les étapes
    stages {

        // ÉTAPE 1 : Jbed l-code mn 【entity-GitHub¦canonical_name=GitHub】
        stage('Checkout') {
            steps {
                // checkout scm = jbed l-code li f 【entity-GitHub¦canonical_name=GitHub】, branch main
                checkout scm
            }
        }

        // ÉTAPE 2 : Installi les dépendances
        stage('Build') {
            steps {
                // pip install = installi Flask li f requirements.txt + pytest bach n-testi
                bat 'pip install -r app/requirements.txt && pip install pytest'
            }
        }

        // ÉTAPE 3 : Testi l'application
        stage('Tests') {
            steps {
                // pytest = kay-jerreb wach / o /health khdamin
                // Ila test wahed khser, pipeline kay-7bes hna, ma kay-kemelch
                bat 'python -m pytest tests/ -v'
            }
        }

        // ÉTAPE 4 : Scan de sécurité (optionnel f TP)
        stage('Scan') {
            steps {
                // Hna normalement kan-diro Trivy bach n-9elbo 3la failles
                // F TP dyalna, khlinaha ghir message
                echo 'Trivy scan (a activer en TP)'
            }
        }

        // ÉTAPE 5 : Bni l'image Docker
        stage('Docker Build') {
            steps {
                // docker build = kay-bni image mn Dockerfile
                // ${BUILD_NUMBER} = numero dyal Build f Jenkins (ex: 11, 12...)
                // latest = akhir version
                bat "docker build -t ${IMAGE}:${BUILD_NUMBER} -t ${IMAGE}:latest ."
            }
        }

        // ÉTAPE 6 : Sift l'image l Docker Hub
        stage('Docker Push') {
            steps {
                // withCredentials = jbed username + password mn Jenkins Credentials
                // credentialsId: docker-hub = smiya li 3tina l credential f Jenkins
                // DOCKER_USER / DOCKER_PASS = variables li ghadi y-t-khebbaw, ma kay-banouch f log
                withCredentials([usernamePassword(credentialsId: 'docker-hub', usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_PASS')]) {
                    // docker login = dkhol l Docker Hub
                    // docker push = sift l'image l Docker Hub
                    bat "docker login -u %DOCKER_USER% -p %DOCKER_PASS% && docker push ${IMAGE}:${BUILD_NUMBER} && docker push ${IMAGE}:latest"
                }
            }
        }

        // ÉTAPE 7 : Deployi f Kubernetes (Minikube)
        stage('Deploy K8s') {
            steps {
                // kubectl apply -f k8s/ = kay-deployi les 3 fichiers : configmap + deployment + service
                // --validate=false = ma t-7awelch t-telechargi openapi mn Jenkins, 7it Jenkins ma3ndoch
                // rollout status = tsenna 7ta Pod y-wli Running, 3ad goul SUCCESS
                bat 'kubectl --validate=false apply -f k8s/ && kubectl set image deployment/cicd-estk-app cicd-estk-app=${IMAGE}:${BUILD_NUMBER} && kubectl rollout status deployment/cicd-estk-app'
            }
        }
    }

    // Hna chno kay-w9e3 mli pipeline kay-sali, naj7 wla fachel
    post {
        // Ila kolchi naj7
        success {
            echo 'Pipeline terminee - SUCCESS'
        }
        // Ila chi étape fchlat
        failure {
            echo 'Echec - verifier les logs'
        }
    }
}