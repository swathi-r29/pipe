pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/swathi-r29/survey.git'
            }
        }

        stage('Install Dependencies') {
            steps {
                dir('survey') {
                    bat 'npm install'
                }
            }
        }

        stage('Build') {
            steps {
                dir('survey') {
                    bat 'npm run build'
                }
            }
        }

        stage('Deploy') {
            steps {
                dir('survey') {
                    bat 'npx serve -s build -l 8081'
                }
            }
        }
    }

    post {
        success {
            echo '✅ Build and Deployment Successful!'
        }
        failure {
            echo '❌ifailed.'
        }
    }
}
