pipeline {
    agent any

    environment {
        IMAGE_NAME = "django-todo-app"
        CONTAINER_NAME = "django-todo-container"
        // Point docker CLI to the TCP port exposed by Docker Desktop,
        // so it works no matter which Windows account Jenkins runs as
        DOCKER_HOST = "tcp://localhost:2375"
        // Full path to docker.exe, in case it's not in the service account's PATH
        DOCKER_EXE = "\"C:\\Users\\riyad\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe\""
    }

    stages {

        stage('Checkout Code') {
            steps {
                echo 'Checking out code...'
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image...'
                bat "%DOCKER_EXE% build -t %IMAGE_NAME% ."
            }
        }

        stage('Stop Old Container') {
            steps {
                echo 'Stopping old container if it is already running...'
                bat "%DOCKER_EXE% rm -f %CONTAINER_NAME% || exit 0"
            }
        }

        stage('Run New Container') {
            steps {
                echo 'Starting new container...'
                bat "%DOCKER_EXE% run -d --name %CONTAINER_NAME% -p 8001:8000 %IMAGE_NAME%"
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully! App is running at http://localhost:8001'
        }
        failure {
            echo 'Pipeline failed. Please check the console output for errors.'
        }
    }
}
