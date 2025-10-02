pipeline {
    agent any
    
    environment {
        DOCKER_IMAGE = 'my-app:${BUILD_NUMBER}'
    }
    
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        
        stage('Build') {
            steps {
                sh './scripts/build.sh'
            }
        }
        
        stage('Test') {
            steps {
                sh './scripts/test.sh'
            }
            post {
                always {
                    publishTestResults testResultsPattern: 'ci/junit.xml'
                    publishCoverageResults sourceFileResolver: sourceFiles('app/src'), sourceDirectories: [[path: 'app/src']]
                }
            }
        }
        
        stage('Code Quality') {
            steps {
                sh 'sonar-scanner'
            }
        }
        
        stage('Deploy') {
            when {
                branch 'main'
            }
            steps {
                sh './scripts/deploy.sh'
            }
        }
    }
    
    post {
        always {
            sh './scripts/cleanup.sh'
        }
    }
}