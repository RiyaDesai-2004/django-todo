
pipeline {
    agent any
 
    environment {
        IMAGE_NAME = "django-todo-app"
        CONTAINER_NAME = "django-todo-container"
    }
 
    stages {
 
        stage('Checkout Code') {
            steps {
                // Jenkins will pull the code from GitHub (configured in job's SCM settings)
                echo 'Checking out code...'
                checkout scm
            }
        }
 
        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image...'
                bat "docker build -t %IMAGE_NAME% ."
            }
        }
 
        stage('Stop Old Container') {
            steps {
                echo 'Stopping old container if it is already running...'
                bat "docker rm -f %CONTAINER_NAME% || exit 0"
            }
        }
 
        stage('Run New Container') {
            steps {
                echo 'Starting new container...'
                bat "docker run -d --name %CONTAINER_NAME% -p 8000:8000 %IMAGE_NAME%"
            }
        }
    }
 
    post {
        success {
            echo 'Pipeline completed successfully! App is running at http://localhost:8000'
        }
        failure {
            echo 'Pipeline failed. Please check the console output for errors.'
        }
    }
}
