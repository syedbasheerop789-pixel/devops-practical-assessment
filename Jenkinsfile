pipeline {

    agent any

    environment {
        IMAGE_NAME = "devops-assessment:1.0"
        CONTAINER_NAME = "devops-app"
    }

    stages {

        stage('Checkout Code') {
            steps {
                echo 'Checking out source code from GitHub'
                checkout scm
            }
        }


        stage('Install Dependencies') {
            steps {
                echo 'Installing Node.js dependencies'

                dir('app') {
                    bat 'npm install'
                }
            }
        }


        stage('Run Tests') {
            steps {
                echo 'Running application tests'

                dir('app') {
                    bat 'npm test'
                }
            }
        }


        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image'

                dir('app') {
                    bat 'docker build -t %IMAGE_NAME% .'
                }
            }
        }


        stage('Trivy Security Scan') {
            steps {
                echo 'Scanning Docker image using Trivy'

                bat '''
                docker save %IMAGE_NAME% -o image.tar

                docker run --rm ^
                -v %CD%:/work ^
                aquasec/trivy:latest ^
                image --input /work/image.tar
                '''
            }
        }


        stage('Deploy Container') {
            steps {
                echo 'Deploying Docker container'

                bat '''
                docker stop %CONTAINER_NAME% || exit /b 0
                docker rm %CONTAINER_NAME% || exit /b 0

                docker run -d ^
                -p 3000:3000 ^
                --name %CONTAINER_NAME% ^
                %IMAGE_NAME%
                '''
            }
        }

    }


    post {

        success {
            echo 'Pipeline completed successfully'
        }

        failure {
            echo 'Pipeline failed. Please check logs.'
        }

        always {
            echo 'Pipeline execution completed'
        }

    }

}