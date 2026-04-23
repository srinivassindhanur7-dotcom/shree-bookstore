pipeline {
    agent any

    stages {

        stage('Clone Code') {
            steps {
               git branch: 'main', url: 'https://github.com/srinivassindhanur7-dotcom/shree-bookstore.git'
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t shreenivasa/shree-bookstore .'
            }
        }

        stage('Login to DockerHub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'docker-cred',
                    usernameVariable: 'USER',
                    passwordVariable: 'PASS'
                )]) {
                    sh 'echo $PASS | docker login -u $USER --password-stdin'
                }
            }
        }

        stage('Push Image') {
            steps {
                sh 'docker push YOUR-DOCKERHUB-USERNAME/shree-bookstore'
            }
        }

        stage('Deploy') {
            steps {
                sh 'docker run -d -p 80:8080 YOUR-DOCKERHUB-USERNAME/shree-bookstore'
            }
        }
    }
}
